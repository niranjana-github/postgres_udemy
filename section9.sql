SELECT name,price, (
select price from products where id=3
) as id3_price
from products where price>867;

select name,price_weight_ratio from (
select name,price/weight as price_weight_ratio
from products
) as p
where price_weight_ratio>5;

SELECT avg(p.order_count)
FROM (
    SELECT user_id,count(*) as order_count from orders
    GROUP BY user_id
) as p

SELECT first_name from users join (
select user_id from orders where product_id=3
) as o
on o.user_id=users.id;

