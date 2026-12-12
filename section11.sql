SELECT name,weight, greatest(30,2*weight)
from products;

SELECT name,price, least(400,0.5*price)
from products;

SELECT name,price,
CASE
    when price>600 then 'high'
    when price>300 then 'med'
    else 'cheap'
END
from products;

SELECT name,price,
CASE
    when price>600 then 'high'
    when price>300 then 'med'
END
from products;
