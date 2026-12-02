
CREATE TABLE cities (
    name VARCHAR(50),
    country VARCHAR(50),
    population INTEGER,
    area INTEGER
);


INSERT INTO cities (name, country, population, area) VALUES
('Delhi', 'India', 532991, 8223),
('Tokyo', 'Japan', 13929286, 2191),
('Shanghai', 'China', 24183300, 6340);

SELECT * FROM cities;
select name,population*area from cities;
select name,population*area as multiplies_area from cities;
