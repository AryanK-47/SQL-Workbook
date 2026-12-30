-- Write your SQLite query below
select refund_id from Refunds
where (paid=0 or paid is null)
and 
(approved =1 
or (approved is null and amount >=5000))
order by refund_id asc;
