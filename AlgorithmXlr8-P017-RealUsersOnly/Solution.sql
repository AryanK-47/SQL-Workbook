select user_id
from Users
where email not like "%@test.com"
and name not like "%test%"
order by user_id asc;