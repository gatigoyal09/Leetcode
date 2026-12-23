# Write your MySQL query statement below
with abc as(
    select num, count(*) as cnt
    from MyNumbers 
    group by num
)


    select max(num) as num
    from abc
    where cnt = 1
