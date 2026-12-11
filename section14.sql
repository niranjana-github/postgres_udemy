CREATE TABLE pdts (
  id SERIAL PRIMARY KEY,
  name VARCHAR,
  department VARCHAR,
  price INTEGER,
  weight INTEGER
);

INSERT INTO pdts (name, department, price, weight)
VALUES
  ('Practical Fresh Shirt', 'Toys', 876.00, 3);

INSERT INTO pdts (name, department, weight)
VALUES
  ('Fresh Shirt', 'clothes', 3);

  ALTER TABLE pdts
  ALTER column price
  set not null;

  UPDATE pdts
  set price=999
  where price is null;

  INSERT INTO pdts (name, department, weight)
VALUES
  ('ajshs', 'dept', 3); --gives error as price is not null

  ALTER table pdts
  alter column price
  set default 999;

  INSERT INTO pdts (name, department, weight)
VALUES
  ('Prac','agaga', 3);

  INSERT INTO pdts (name, department, price, weight)
VALUES
  ('Fresh Shirt', 'asdfghjk', 8.00, 3);

  alter table pdts
  add unique(name)
  
  INSERT INTO pdts (name, department, price, weight)
VALUES
  ('Fresh Shirt', 'Toys', 876.00, 3); --GIVES ERROR

ALTER TABLE pdts
drop constraint products_name_key;

--for multiple columns-multi colum uniqueness:
alter table pdts
add unique(name,department);
insert into pdts(name,department,price,weight) values
('Practical Fresh Shirt','ahshveu',233,2) --do not give error
insert into products(name,department,price,weight) values
('Practical Fresh Shirt','Toys',233,2) --give error

alter table products
drop constraint products_name_department_key;

--negative constraint
alter table pdts
add check(price>0);

insert into pdts(name,department,price,weight) values
('belt','clothes',-99,2); --gives error

--new table ordersss

CREATE TABLE ordersss (
  id SERIAL PRIMARY KEY,
  name varchar(30) not null,
  created_at timestamp not null,
  esti_delivery timestamp not null,
  check (created_at<esti_delivery)
  
);

INSERT INTO ordersss (name,created_at,esti_delivery) values('shirt','2026-11-12 4:00pm','2027-01-01 3:00pm');
INSERT INTO ordersss (name,created_at,esti_delivery) values('shirt','2027-11-12 4:00pm','2027-01-01 3:00pm'); 
--line 81 gives error as it failed the check cosntriant




 