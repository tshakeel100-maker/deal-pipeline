create table profiles(id uuid primary key references auth.users on delete cascade, name text not null, role text not null check(role in('agent','manager')));
create table deals(id uuid primary key default gen_random_uuid(), agent_id uuid not null default auth.uid() references profiles,
 address text not null, seller text not null, phone text not null default '', value numeric not null check(value>=0),
 stage text not null default 'lead' check(stage in('lead','evaluating','offer_made','negotiation','under_contract','closed','lost')),
 next_step text, next_due date, closing_date date, last_activity_at timestamptz not null default now(), created_at timestamptz not null default now());
create table activities(id bigint generated always as identity primary key, deal_id uuid not null references deals on delete cascade,
 body text not null check(length(trim(body))>0), created_at timestamptz not null default now());
create index on deals(agent_id); create index on activities(deal_id);

create function check_deal() returns trigger language plpgsql as $$ begin
 if new.stage<>old.stage and not new.stage = any(case old.stage
  when 'lead' then array['evaluating','lost'] when 'evaluating' then array['offer_made','lead','lost']
  when 'offer_made' then array['negotiation','under_contract','evaluating','lost']
  when 'negotiation' then array['under_contract','offer_made','lost']
  when 'under_contract' then array['closed','negotiation','lost'] when 'lost' then array['lead'] else array[]::text[] end)
 then raise exception 'Cannot move from % to %',old.stage,new.stage; end if;
 return new; end $$;
create trigger check_deal before update on deals for each row execute function check_deal();

create function log_deal() returns trigger language plpgsql security definer set search_path=public as $$ begin
 if tg_op='INSERT' then insert into activities(deal_id,body) values(new.id,'Deal created');
 elsif new.stage<>old.stage then insert into activities(deal_id,body) values(new.id,'Stage: '||old.stage||' to '||new.stage);
 elsif (new.next_step,new.next_due,new.closing_date) is distinct from (old.next_step,old.next_due,old.closing_date) then
  insert into activities(deal_id,body) values(new.id,concat('Next step: ',new.next_step,', due ',new.next_due,'. Closing: ',coalesce(new.closing_date::text,'not set')));
 end if; return new; end $$;
create trigger log_deal after insert or update on deals for each row execute function log_deal();

create function touch_deal() returns trigger language plpgsql security definer set search_path=public as $$ begin
 update deals set last_activity_at=new.created_at where id=new.deal_id; return new; end $$;
create trigger touch_deal after insert on activities for each row execute function touch_deal();

create function is_manager() returns boolean language sql stable security definer set search_path=public as
 $$ select exists(select 1 from profiles where id=auth.uid() and role='manager') $$;
alter table profiles enable row level security; alter table deals enable row level security; alter table activities enable row level security;
create policy own_profile on profiles for select using(id=auth.uid());
create policy read_deals on deals for select using(agent_id=auth.uid() or is_manager());
create policy add_deals on deals for insert with check(agent_id=auth.uid() and not is_manager());
create policy edit_deals on deals for update using(agent_id=auth.uid() and not is_manager());
create policy read_acts on activities for select using(exists(select 1 from deals d where d.id=deal_id));
create policy add_acts on activities for insert with check(exists(select 1 from deals d where d.id=deal_id and d.agent_id=auth.uid()));

grant usage on schema public to authenticated;

grant select on table public.profiles to authenticated;

grant select, insert, update on table public.deals
to authenticated;

grant select, insert on table public.activities
to authenticated;