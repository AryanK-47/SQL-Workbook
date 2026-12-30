-- Write your SQLite query below
select product_id,name,
round(price*(1-coalesce(discount_pct,0)/100.0),2) as final_price 
from Products
where
round(price*(1-coalesce(discount_pct,0)/100.0),2) <1000
order by final_price,product_id;
