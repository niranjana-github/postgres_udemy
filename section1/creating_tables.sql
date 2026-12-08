CREATE TABLE cities(
    name varchar(50),
    country varchar(50),
    population integer,
    area integer
);
INSERT INTO cities (name, country, population, area) VALUES
('Delhi', 'India', 532991, 8223),
('Tokyo', 'Japan', 13929286, 2191),
('Shanghai', 'China', 24183300, 6340)


SELECT * FROM cities;

SELECT name || ', ' || country
FROM cities;

SELECT country,population from cities;
SELECT CONCAT(name,country) as location from cities;
SELECT CONCAT(upper(name),', ',upper(country)) as location from cities;

SELECT name,area from cities where population > 4000;
SELECT name,area from cities where area between 2000 and 7000;
SELECT name,area from cities where name not in ('Shanghai','Tokyo');

UPDATE cities SET population = 532421992 WHERE name = 'Delhi';
SELECT * FROM cities;,

DELETE FROM cities WHERE name = 'Tokyo';
SELECT * FROM cities;