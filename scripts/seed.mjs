import fs from 'node:fs'
const p = JSON.parse(fs.readFileSync(new URL('./properties.json', import.meta.url)))
const q = s => `'${String(s).replaceAll("'", "''")}'`
const names = ['Maria Lopez','James Carter','Aisha Khan','Robert Nguyen','Linda Brooks','David Okafor']
const stages = ['lead','evaluating','offer_made','negotiation','under_contract','lead','evaluating','offer_made','negotiation','closed','under_contract','lost']
console.log(`-- Sample data. Create daniel@example.com and priya@example.com in Supabase Auth first.
insert into profiles select id, case when email like 'daniel%' then 'Daniel' else 'Priya' end, case when email like 'daniel%' then 'agent' else 'manager' end from auth.users where email in('daniel@example.com','priya@example.com');`)
p.forEach((x, i) => {
  const s = stages[i % 12], open = !['closed','lost'].includes(s), quiet = i % 4 === 0 ? 9 : i % 3 === 0 ? 1 : 0
  const due = !open || i % 11 === 5 ? 'null' : `current_date + ${[-4, 0, 2, 5, 8][i % 5]}`
  console.log(`with d as (insert into deals(agent_id,address,seller,phone,value,stage,next_step,next_due,closing_date)
select id,${q(`${x.address}, ${x.city}`)},${q(names[i % 6])},'555-01${String(i).padStart(2, '0')}',${x.list_price},'${s}',${due === 'null' ? 'null' : "'Follow up with seller'"},${due},${s === 'under_contract' ? `current_date + ${i % 2 ? 4 : 20}` : 'null'} from profiles where role='agent' returning id)
select id from d;
update activities set created_at=now()-interval '${quiet} days' where deal_id=(select id from deals where address=${q(`${x.address}, ${x.city}`)});
update deals set last_activity_at=now()-interval '${quiet} days' where address=${q(`${x.address}, ${x.city}`)};`)
  if (s === 'lost') console.log(`insert into activities(deal_id,body,created_at) select id,'Fell through: seller accepted another offer',now() from deals where address=${q(`${x.address}, ${x.city}`)};`)
})
