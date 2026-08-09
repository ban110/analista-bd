select *
from housing

select "Price"
from housing
limit 10;

-- permite ver todas las columnas 
select column_name
from information_schema.columns
where table_name = 'housing';


-- 1. crear una tabla de trabajo, copia de otra
create table housing_clean as select *
from housing;

select *
from housing_clean
limit 5;
-- 2. OJO: revicion de las columnas
select column_name
from information_schema.columns
where table_name = 'housing_clean';

-- 3. Renombrando las tablas,
alter table housing_clean
rename column "Avg. Area Income" to avg_area_income;
alter table housing_clean
rename column "Avg. Area House Age" to avg_area_house_age;
ALTER TABLE housing_clean
RENAME COLUMN "Avg. Area Number of Rooms" TO avg_area_number_of_rooms;
ALTER TABLE housing_clean
RENAME COLUMN "Avg. Area Number of Bedrooms" TO avg_area_number_of_bedrooms;
ALTER TABLE housing_clean
RENAME COLUMN "Area Population" TO area_population;
ALTER TABLE housing_clean
RENAME COLUMN "Price" TO price;
ALTER TABLE housing_clean
RENAME COLUMN "Address" TO address;

-- consulta de cuantas filas hay y cuatas son null
SELECT COUNT(*)
FROM housing_clean;
-- consultando simple
SELECT
COUNT(*) AS total_filas,
COUNT(avg_area_income) AS income_no_nulos
FROM housing_clean;
-- otra formas en general
SELECT
    COUNT(*) AS total_filas,
    COUNT(avg_area_income) AS avg_area_income,
    COUNT(avg_area_house_age) AS avg_area_house_age,
    COUNT(avg_area_number_of_rooms) AS avg_area_number_of_rooms,
    COUNT(avg_area_number_of_bedrooms) AS avg_area_number_of_bedrooms,
    COUNT(area_population) AS area_population,
    COUNT(price) AS price,
    COUNT(address) AS address
FROM housing_clean;

-- 4. cosuiltas simples

select price
from housing_clean;

select price, address
from housing_clean;

select avg_area_income, area_population, price
from housing_clean;

select *
from housing_clean
limit 10;

select price
from housing_clean
limit 10;

SELECT avg_area_income,
       price
FROM housing_clean
LIMIT 5;
