# Write your MySQL query statement below
with abc as(
    select customer_number, count(*) as cnt
    from orders 
    group by customer_number
)

select customer_number 
from abc
where cnt = (
    select max(cnt) from abc
)

