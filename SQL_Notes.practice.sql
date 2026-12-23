select * FROM orders

#GROUP BY Clause:
select cust_id,
       sum(total_amount) AS total_sales
from orders
group by cust_id;

#HAVING Clause:
select cust_id,
       sum(total_amount) AS total_sales
from orders
group by cust_id
having sum(total_amount) > 100;

