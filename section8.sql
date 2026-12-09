(
    SELECT * FROM products order by price desc limit 5
)

UNION 
(
    SELECT * FROM products order by price/weight desc limit 6
);

SELECT name FROM products
union all
SELECT price FROM products; --UNION types character varying and integer cannot be matched

(
    SELECT * FROM products order by price desc limit 5
)

intersect 
(
    SELECT * FROM products order by price/weight desc limit 6
);

(
    SELECT * FROM products order by price desc limit 4
)

EXCEPT 
(
    SELECT * FROM products order by price/weight desc limit 4
);