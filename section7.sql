select * FROM products
order by price ,weight DESC;

select * FROM products 
offset 20;

SELECT *FROM users
limit 1000;

SELECT *FROM products
order by price DESC
limit 5
offset 2; --the first 2 rows are skipped and the next 5 rows are returned
