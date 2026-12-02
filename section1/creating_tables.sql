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