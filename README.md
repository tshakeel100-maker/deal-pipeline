# Deal Pipeline (Track 2)
Keeps an agent's deals from slipping and shows the manager the pipeline. React, TypeScript, Vite, Supabase (Postgres, Auth, RLS). All seeded data is synthetic.

## Setup
1. Create a Supabase project. Under Authentication, add `daniel@example.com` and `priya@example.com` with passwords (auto-confirm), and turn off public sign-ups.
2. In the SQL editor run `supabase/schema.sql`, then `supabase/seed.sql` (once).
3. `cp .env.example .env`, fill in the project URL and anon key, then `npm install && npm run dev`.

Test with `npm test`. `node scripts/check-db.mjs` checks schema, seed, permissions and transitions in an in-memory Postgres.

## Deploy
Import the repo in Vercel (Vite preset), add the two variables from `.env.example`, deploy.

## Structure
`src/rules.ts` rules, `src/App.tsx` screens, `supabase/` schema and seed. Tables: profiles, deals, activities.
