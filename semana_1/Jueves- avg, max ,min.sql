-- Jueves: Funciones de agregacion AVG, MIN y MAX

-- AVG average = promedio
select avg(price)
from housing_clean;

--MIN entrega el minimo de la columna
select min(price)
from housing_clean;

-- MAX esntrega el valor mas alto
select max(price)
from housing_clean

-- Ejercicios:
-- 1. muestrame la vivienda mas cara?
select address, price
from housing_clean
order by price desc
limit 1;

select max(price)
from housing_clean;
-- no se usa max por que solo muestra el mayor de una columna

-- 2. la vivienda mas economica 
select address, price
from housing_clean 
order by price asc
limit 1;

-- 3. se requiere el ingreso promedio de la zona.
select *
from housing_clean
--avg_area_income
select AVG(avg_area_income)
from housing_clean

-- 4. cual es el ingrecio promedio, de la zona donde las viviendas cuestan
-- mas de 1 millon?
select avg(avg_area_income)
from housing_clean
where price > 1000000;