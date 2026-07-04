-- martes: count, distinct y where

-- antes consulta de columnas
select column_name
from information_schema.columns
where table_name = 'housing';

-- crear una tabla de trabajo, copia de otra
create table housing_clean as select *
from housing;

-- preguntas cuantas viviendas tenemos registradas?
select count(*)
from housing_clean;
-- respuesta tiene 5000 datos

select count(price)
from housing_clean; -- la columna tiene 5000 fila
					-- pero solo cuenta los no null

-- DISTINCT
select distinct address
from housing_clean;

-- where
-- pregunta: muestrame solo las viviendas que cuestan mas de 1 millon
select *
from housing_clean
where price > 1000000;

select price, avg_area_income
from housing_clean
where avg_area_income > 80000;






