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

SELECT id from orders where product_id in (
select id from products where price/weight>50
);

SELECT name,price from products where price> (
select avg(price) from products
);

SELECT name,department from products
where department not in(
select department from products where price<100
);

SELECT name,department,price from products
where price> all(
select price from products where department='Industrial'
);

SELECT name,department,price from products
where price> some(
select price from products where department='Industrial'
);


select name,department,price from products as p1 
where p1.price=(
    select max(price) from products as p2
    where p1.department=p2.department
);

SELECT p1.name, (
select count(*) from orders as o1 where o1.product_id=p1.id
) from products as p1;

    select (
    select max(price) from products
    )/(select avg(price) from products);

 select 
    (select max(price) from products)as max_price,
    (select avg(price) from products) as avg_price;
--without from

