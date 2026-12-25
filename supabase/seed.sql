-- Sample data. Create daniel@example.com and priya@example.com in Supabase Auth first.
insert into profiles select id, case when email like 'daniel%' then 'Daniel' else 'Priya' end, case when email like 'daniel%' then 'agent' else 'manager' end from auth.users where email in('daniel@example.com','priya@example.com');
with d as (insert into deals(agent_id,address,seller,phone,value,stage,next_step,next_due,closing_date)
select id,'1525 Hickory Ln, Fort Worth','Maria Lopez','555-0100',156000,'lead','Follow up with seller',current_date + -4,null from profiles where role='agent' returning id)
select id from d;
update activities set created_at=now()-interval '9 days' where deal_id=(select id from deals where address='1525 Hickory Ln, Fort Worth');
update deals set last_activity_at=now()-interval '9 days' where address='1525 Hickory Ln, Fort Worth';
with d as (insert into deals(agent_id,address,seller,phone,value,stage,next_step,next_due,closing_date)
select id,'2716 Willow Ln, Atlanta','James Carter','555-0101',184000,'evaluating','Follow up with seller',current_date + 0,null from profiles where role='agent' returning id)
select id from d;
update activities set created_at=now()-interval '0 days' where deal_id=(select id from deals where address='2716 Willow Ln, Atlanta');
update deals set last_activity_at=now()-interval '0 days' where address='2716 Willow Ln, Atlanta';
with d as (insert into deals(agent_id,address,seller,phone,value,stage,next_step,next_due,closing_date)
select id,'6302 Maple Ct, Fort Worth','Aisha Khan','555-0102',340000,'offer_made','Follow up with seller',current_date + 2,null from profiles where role='agent' returning id)
select id from d;
update activities set created_at=now()-interval '0 days' where deal_id=(select id from deals where address='6302 Maple Ct, Fort Worth');
update deals set last_activity_at=now()-interval '0 days' where address='6302 Maple Ct, Fort Worth';
with d as (insert into deals(agent_id,address,seller,phone,value,stage,next_step,next_due,closing_date)
select id,'2765 Walnut Dr, Dallas','Robert Nguyen','555-0103',147000,'negotiation','Follow up with seller',current_date + 5,null from profiles where role='agent' returning id)
select id from d;
update activities set created_at=now()-interval '1 days' where deal_id=(select id from deals where address='2765 Walnut Dr, Dallas');
update deals set last_activity_at=now()-interval '1 days' where address='2765 Walnut Dr, Dallas';
with d as (insert into deals(agent_id,address,seller,phone,value,stage,next_step,next_due,closing_date)
select id,'626 Ash Dr, Houston','Linda Brooks','555-0104',373000,'under_contract','Follow up with seller',current_date + 8,current_date + 20 from profiles where role='agent' returning id)
select id from d;
update activities set created_at=now()-interval '9 days' where deal_id=(select id from deals where address='626 Ash Dr, Houston');
update deals set last_activity_at=now()-interval '9 days' where address='626 Ash Dr, Houston';
with d as (insert into deals(agent_id,address,seller,phone,value,stage,next_step,next_due,closing_date)
select id,'9678 Magnolia Ct, Atlanta','David Okafor','555-0105',144000,'lead',null,null,null from profiles where role='agent' returning id)
select id from d;
update activities set created_at=now()-interval '0 days' where deal_id=(select id from deals where address='9678 Magnolia Ct, Atlanta');
update deals set last_activity_at=now()-interval '0 days' where address='9678 Magnolia Ct, Atlanta';
with d as (insert into deals(agent_id,address,seller,phone,value,stage,next_step,next_due,closing_date)
select id,'6353 Hickory Ln, Fort Worth','Maria Lopez','555-0106',287000,'evaluating','Follow up with seller',current_date + 0,null from profiles where role='agent' returning id)
select id from d;
update activities set created_at=now()-interval '1 days' where deal_id=(select id from deals where address='6353 Hickory Ln, Fort Worth');
update deals set last_activity_at=now()-interval '1 days' where address='6353 Hickory Ln, Fort Worth';
with d as (insert into deals(agent_id,address,seller,phone,value,stage,next_step,next_due,closing_date)
select id,'8302 Ash Ave, Memphis','James Carter','555-0107',240000,'offer_made','Follow up with seller',current_date + 2,null from profiles where role='agent' returning id)
select id from d;
update activities set created_at=now()-interval '0 days' where deal_id=(select id from deals where address='8302 Ash Ave, Memphis');
update deals set last_activity_at=now()-interval '0 days' where address='8302 Ash Ave, Memphis';
with d as (insert into deals(agent_id,address,seller,phone,value,stage,next_step,next_due,closing_date)
select id,'5139 Elm St, Houston','Aisha Khan','555-0108',321000,'negotiation','Follow up with seller',current_date + 5,null from profiles where role='agent' returning id)
select id from d;
update activities set created_at=now()-interval '9 days' where deal_id=(select id from deals where address='5139 Elm St, Houston');
update deals set last_activity_at=now()-interval '9 days' where address='5139 Elm St, Houston';
with d as (insert into deals(agent_id,address,seller,phone,value,stage,next_step,next_due,closing_date)
select id,'8936 Ash Blvd, Houston','Robert Nguyen','555-0109',256000,'closed',null,null,null from profiles where role='agent' returning id)
select id from d;
update activities set created_at=now()-interval '1 days' where deal_id=(select id from deals where address='8936 Ash Blvd, Houston');
update deals set last_activity_at=now()-interval '1 days' where address='8936 Ash Blvd, Houston';
with d as (insert into deals(agent_id,address,seller,phone,value,stage,next_step,next_due,closing_date)
select id,'1264 Willow Blvd, Indianapolis','Linda Brooks','555-0110',187000,'under_contract','Follow up with seller',current_date + -4,current_date + 20 from profiles where role='agent' returning id)
select id from d;
update activities set created_at=now()-interval '0 days' where deal_id=(select id from deals where address='1264 Willow Blvd, Indianapolis');
update deals set last_activity_at=now()-interval '0 days' where address='1264 Willow Blvd, Indianapolis';
with d as (insert into deals(agent_id,address,seller,phone,value,stage,next_step,next_due,closing_date)
select id,'4082 Ash Ln, Atlanta','David Okafor','555-0111',255000,'lost',null,null,null from profiles where role='agent' returning id)
select id from d;
update activities set created_at=now()-interval '0 days' where deal_id=(select id from deals where address='4082 Ash Ln, Atlanta');
update deals set last_activity_at=now()-interval '0 days' where address='4082 Ash Ln, Atlanta';
insert into activities(deal_id,body,created_at) select id,'Fell through: seller accepted another offer',now() from deals where address='4082 Ash Ln, Atlanta';
with d as (insert into deals(agent_id,address,seller,phone,value,stage,next_step,next_due,closing_date)
select id,'3240 Elm Ct, Kansas City','Maria Lopez','555-0112',128000,'lead','Follow up with seller',current_date + 2,null from profiles where role='agent' returning id)
select id from d;
update activities set created_at=now()-interval '9 days' where deal_id=(select id from deals where address='3240 Elm Ct, Kansas City');
update deals set last_activity_at=now()-interval '9 days' where address='3240 Elm Ct, Kansas City';
with d as (insert into deals(agent_id,address,seller,phone,value,stage,next_step,next_due,closing_date)
select id,'3973 Cedar Ln, Atlanta','James Carter','555-0113',153000,'evaluating','Follow up with seller',current_date + 5,null from profiles where role='agent' returning id)
select id from d;
update activities set created_at=now()-interval '0 days' where deal_id=(select id from deals where address='3973 Cedar Ln, Atlanta');
update deals set last_activity_at=now()-interval '0 days' where address='3973 Cedar Ln, Atlanta';
with d as (insert into deals(agent_id,address,seller,phone,value,stage,next_step,next_due,closing_date)
select id,'8074 Cedar Ave, Kansas City','Aisha Khan','555-0114',213000,'offer_made','Follow up with seller',current_date + 8,null from profiles where role='agent' returning id)
select id from d;
update activities set created_at=now()-interval '0 days' where deal_id=(select id from deals where address='8074 Cedar Ave, Kansas City');
update deals set last_activity_at=now()-interval '0 days' where address='8074 Cedar Ave, Kansas City';
with d as (insert into deals(agent_id,address,seller,phone,value,stage,next_step,next_due,closing_date)
select id,'3954 Magnolia St, Memphis','Robert Nguyen','555-0115',137000,'negotiation','Follow up with seller',current_date + -4,null from profiles where role='agent' returning id)
select id from d;
update activities set created_at=now()-interval '1 days' where deal_id=(select id from deals where address='3954 Magnolia St, Memphis');
update deals set last_activity_at=now()-interval '1 days' where address='3954 Magnolia St, Memphis';
with d as (insert into deals(agent_id,address,seller,phone,value,stage,next_step,next_due,closing_date)
select id,'2245 Sycamore Blvd, Kansas City','Linda Brooks','555-0116',166000,'under_contract',null,null,current_date + 20 from profiles where role='agent' returning id)
select id from d;
update activities set created_at=now()-interval '9 days' where deal_id=(select id from deals where address='2245 Sycamore Blvd, Kansas City');
update deals set last_activity_at=now()-interval '9 days' where address='2245 Sycamore Blvd, Kansas City';
with d as (insert into deals(agent_id,address,seller,phone,value,stage,next_step,next_due,closing_date)
select id,'2685 Juniper Ct, Fort Worth','David Okafor','555-0117',159000,'lead','Follow up with seller',current_date + 2,null from profiles where role='agent' returning id)
select id from d;
update activities set created_at=now()-interval '0 days' where deal_id=(select id from deals where address='2685 Juniper Ct, Fort Worth');
update deals set last_activity_at=now()-interval '0 days' where address='2685 Juniper Ct, Fort Worth';
with d as (insert into deals(agent_id,address,seller,phone,value,stage,next_step,next_due,closing_date)
select id,'5718 Elm Blvd, Fort Worth','Maria Lopez','555-0118',428000,'evaluating','Follow up with seller',current_date + 5,null from profiles where role='agent' returning id)
select id from d;
update activities set created_at=now()-interval '1 days' where deal_id=(select id from deals where address='5718 Elm Blvd, Fort Worth');
update deals set last_activity_at=now()-interval '1 days' where address='5718 Elm Blvd, Fort Worth';
with d as (insert into deals(agent_id,address,seller,phone,value,stage,next_step,next_due,closing_date)
select id,'7340 Birch Blvd, Fort Worth','James Carter','555-0119',106000,'offer_made','Follow up with seller',current_date + 8,null from profiles where role='agent' returning id)
select id from d;
update activities set created_at=now()-interval '0 days' where deal_id=(select id from deals where address='7340 Birch Blvd, Fort Worth');
update deals set last_activity_at=now()-interval '0 days' where address='7340 Birch Blvd, Fort Worth';
with d as (insert into deals(agent_id,address,seller,phone,value,stage,next_step,next_due,closing_date)
select id,'754 Mesquite Dr, Dallas','Aisha Khan','555-0120',189000,'negotiation','Follow up with seller',current_date + -4,null from profiles where role='agent' returning id)
select id from d;
update activities set created_at=now()-interval '9 days' where deal_id=(select id from deals where address='754 Mesquite Dr, Dallas');
update deals set last_activity_at=now()-interval '9 days' where address='754 Mesquite Dr, Dallas';
with d as (insert into deals(agent_id,address,seller,phone,value,stage,next_step,next_due,closing_date)
select id,'4166 Pine Ave, Houston','Robert Nguyen','555-0121',94000,'closed',null,null,null from profiles where role='agent' returning id)
select id from d;
update activities set created_at=now()-interval '1 days' where deal_id=(select id from deals where address='4166 Pine Ave, Houston');
update deals set last_activity_at=now()-interval '1 days' where address='4166 Pine Ave, Houston';
with d as (insert into deals(agent_id,address,seller,phone,value,stage,next_step,next_due,closing_date)
select id,'1238 Ash Dr, Atlanta','Linda Brooks','555-0122',134000,'under_contract','Follow up with seller',current_date + 2,current_date + 20 from profiles where role='agent' returning id)
select id from d;
update activities set created_at=now()-interval '0 days' where deal_id=(select id from deals where address='1238 Ash Dr, Atlanta');
update deals set last_activity_at=now()-interval '0 days' where address='1238 Ash Dr, Atlanta';
with d as (insert into deals(agent_id,address,seller,phone,value,stage,next_step,next_due,closing_date)
select id,'7250 Hickory Ct, Dallas','David Okafor','555-0123',95000,'lost',null,null,null from profiles where role='agent' returning id)
select id from d;
update activities set created_at=now()-interval '0 days' where deal_id=(select id from deals where address='7250 Hickory Ct, Dallas');
update deals set last_activity_at=now()-interval '0 days' where address='7250 Hickory Ct, Dallas';
insert into activities(deal_id,body,created_at) select id,'Fell through: seller accepted another offer',now() from deals where address='7250 Hickory Ct, Dallas';
with d as (insert into deals(agent_id,address,seller,phone,value,stage,next_step,next_due,closing_date)
select id,'5244 Sycamore St, Kansas City','Maria Lopez','555-0124',218000,'lead','Follow up with seller',current_date + 8,null from profiles where role='agent' returning id)
select id from d;
update activities set created_at=now()-interval '9 days' where deal_id=(select id from deals where address='5244 Sycamore St, Kansas City');
update deals set last_activity_at=now()-interval '9 days' where address='5244 Sycamore St, Kansas City';
with d as (insert into deals(agent_id,address,seller,phone,value,stage,next_step,next_due,closing_date)
select id,'2952 Hickory Ct, Kansas City','James Carter','555-0125',176000,'evaluating','Follow up with seller',current_date + -4,null from profiles where role='agent' returning id)
select id from d;
update activities set created_at=now()-interval '0 days' where deal_id=(select id from deals where address='2952 Hickory Ct, Kansas City');
update deals set last_activity_at=now()-interval '0 days' where address='2952 Hickory Ct, Kansas City';
with d as (insert into deals(agent_id,address,seller,phone,value,stage,next_step,next_due,closing_date)
select id,'2881 Sycamore St, Atlanta','Aisha Khan','555-0126',271000,'offer_made','Follow up with seller',current_date + 0,null from profiles where role='agent' returning id)
select id from d;
update activities set created_at=now()-interval '0 days' where deal_id=(select id from deals where address='2881 Sycamore St, Atlanta');
update deals set last_activity_at=now()-interval '0 days' where address='2881 Sycamore St, Atlanta';
with d as (insert into deals(agent_id,address,seller,phone,value,stage,next_step,next_due,closing_date)
select id,'7562 Magnolia Blvd, Atlanta','Robert Nguyen','555-0127',106000,'negotiation',null,null,null from profiles where role='agent' returning id)
select id from d;
update activities set created_at=now()-interval '1 days' where deal_id=(select id from deals where address='7562 Magnolia Blvd, Atlanta');
update deals set last_activity_at=now()-interval '1 days' where address='7562 Magnolia Blvd, Atlanta';
with d as (insert into deals(agent_id,address,seller,phone,value,stage,next_step,next_due,closing_date)
select id,'923 Birch Ave, Houston','Linda Brooks','555-0128',194000,'under_contract','Follow up with seller',current_date + 5,current_date + 20 from profiles where role='agent' returning id)
select id from d;
update activities set created_at=now()-interval '9 days' where deal_id=(select id from deals where address='923 Birch Ave, Houston');
update deals set last_activity_at=now()-interval '9 days' where address='923 Birch Ave, Houston';
with d as (insert into deals(agent_id,address,seller,phone,value,stage,next_step,next_due,closing_date)
select id,'4347 Ash Ave, Indianapolis','David Okafor','555-0129',322000,'lead','Follow up with seller',current_date + 8,null from profiles where role='agent' returning id)
select id from d;
update activities set created_at=now()-interval '0 days' where deal_id=(select id from deals where address='4347 Ash Ave, Indianapolis');
update deals set last_activity_at=now()-interval '0 days' where address='4347 Ash Ave, Indianapolis';
