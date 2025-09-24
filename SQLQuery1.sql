select 
    u.users_id,
    sum(try_cast(replace(replace(t.amount, '$', ''), ',', '') as decimal(18,2))) as total_spent
from transactions t
join users u on t.client_id = u.users_id
group by u.users_id
order by total_spent desc



select 
    c.card_type,
    sum(try_cast(replace(replace(t.amount, '$', ''), ',', '') as decimal(18,2))) as total_spent
from transactions t
join cards c on t.card_id = c.card_id
group by c.card_type
order by total_spent desc



select 
    u.gender,
    sum(try_cast(replace(replace(t.amount, '$', ''), ',', '') as decimal(18,2))) as total_spent
from transactions t
join users u on t.client_id = u.users_id
group by u.gender
order by total_spent desc



select 
    t.merchant_state,
    sum(try_cast(replace(replace(t.amount, '$', ''), ',', '') as decimal(18,2))) as total_spent
from transactions t
group by t.merchant_state
order by total_spent desc


select 
    c.card_brand,
    count(*) as total_transactions
from transactions t
join cards c on t.card_id = c.card_id
group by c.card_brand
order by total_transactions desc




select 
    u.users_id,
    avg(try_cast(replace(replace(t.amount, '$', ''), ',', '') as decimal(18,2))) as avg_spent
from transactions t
join users u on t.client_id = u.users_id
group by u.users_id
order by avg_spent desc




select 
    t.merchant_id,
    sum(try_cast(replace(replace(t.amount, '$', ''), ',', '') as decimal(18,2))) as total_received
from transactions t
group by t.merchant_id
order by total_received desc


select 
    t.errors,
    count(*) as num_transactions
from transactions t
where t.errors is not null
group by t.errors
order by num_transactions desc



select 
    c.has_chip,
    sum(try_cast(replace(replace(t.amount, '$', ''), ',', '') as decimal(18,2))) as total_spent,
    count(*) as num_transactions
from transactions t
join cards c on t.card_id = c.card_id
group by c.has_chip



select 
    t.merchant_city,
    count(*) as num_transactions,
    sum(try_cast(replace(replace(t.amount, '$', ''), ',', '') as decimal(18,2))) as total_spent
from transactions t
group by t.merchant_city
order by total_spent desc



select 
    u.users_id,
    c.credit_limit
from cards c
join users u on c.client_id = u.users_id
order by c.credit_limit desc



select 
    u.users_id,
    format(t.date, 'yyyy-MM') as month,
    sum(try_cast(replace(replace(t.amount, '$', ''), ',', '') as decimal(18,2))) as total_spent
from transactions t
join users u on t.client_id = u.users_id
group by u.users_id, format(t.date, 'yyyy-MM')
order by u.users_id, month


select 
    c.card_brand,
    avg(try_cast(replace(replace(t.amount, '$', ''), ',', '') as decimal(18,2))) as avg_spent
from transactions t
join cards c on t.card_id = c.card_id
group by c.card_brand
order by avg_spent desc


select 
    u.users_id,
    count(c.card_id) as num_cards
from users u
join cards c on u.users_id = c.client_id
group by u.users_id
order by num_cards desc



select 
    sum(try_cast(nullif(ltrim(rtrim(replace(replace(t.amount, '$', ''), ',', ''))), '') as decimal(18,2))) as total_amount
from transactions t
where try_cast(nullif(ltrim(rtrim(replace(replace(t.amount, '$', ''), ',', ''))), '') as decimal(18,2)) is not null