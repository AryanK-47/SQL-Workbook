-- Write your SQLite query below
select user_id from Users 
where (plan in ('pro','team') or (plan='free' and trial_end >= '2024-06-30'))
and 
(banned=0 or banned is null)
and last_login >= '2024-06-01'
AND last_login < '2024-07-01'
order by user_id;
