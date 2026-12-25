import fs from 'node:fs';
import assert from 'node:assert/strict';
import { PGlite } from '@electric-sql/pglite';

const db = new PGlite();

try {
  await db.exec(`
    create role authenticated nologin;
    create schema auth;

    create table auth.users(
      id uuid primary key default gen_random_uuid(),
      email text
    );

    create function auth.uid()
    returns uuid language sql as $$
      select nullif(
        current_setting('test.uid', true), ''
      )::uuid
    $$;

    grant usage on schema auth to authenticated;

    insert into auth.users(email)
    values ('daniel@example.com'),
           ('priya@example.com');
  `);

  for (const f of ['schema', 'seed']) {
    await db.exec(
      fs.readFileSync(`supabase/${f}.sql`, 'utf8')
    );
  }

  const total = Number(
    (await db.query(
      'select count(*) n from deals'
    )).rows[0].n
  );

  assert.equal(total, 30);
  console.log('PASS: 30 synthetic deals loaded');

  const users = (
    await db.query('select id, role from profiles')
  ).rows;

  for (const { id, role } of users) {
    await db.exec('reset role');

    const owned = Number(
      (await db.query(
        'select count(*) n from deals where agent_id = $1',
        [id]
      )).rows[0].n
    );

    await db.exec(`
      set test.uid = '${id}';
      set role authenticated;
    `);

    const visible = Number(
      (await db.query(
        'select count(*) n from deals'
      )).rows[0].n
    );

    assert.equal(
      visible,
      role === 'manager' ? total : owned
    );

    const result = await db.query(`
      update deals
      set next_step = 'Test follow-up'
      where stage = 'lead'
      returning id
    `);

    if (role === 'manager') {
      assert.equal(result.rows.length, 0);
    } else {
      assert.ok(result.rows.length > 0);
    }

    console.log(
      'PASS:', role,
      'sees', visible,
      'can edit', result.rows.length
    );
  }

  await db.exec('reset role');

  await assert.rejects(
    db.query(`
      update deals
      set stage = 'closed'
      where stage = 'lead'
    `),
    /Cannot move/
  );

  console.log('PASS: Invalid transition blocked');
  console.log('All database checks passed!');
} finally {
  await db.close();
}