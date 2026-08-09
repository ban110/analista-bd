-- JUEVES 1: se realizara practicas integradas.

-- 1. cuantas viviendas hay registradas en la vase de datos?
select count(address)
from housing_clean   -- sol 5000

-- 2. cual es el precio promedio de todas las viviendas?
select avg(price)
from housing_clean -- 1232072.7

-- 3. cual es la vivienda mas cara?
select price, address
from housing_clean
order by price desc
limit 1; -- 2469065.6 /USNS vargas

-- 4. el gerente quiere las 10 viviendas mas baratas
select address, price
from housing_clean
order by price asc
limit 10; 

-- 5. cuantas viviendas cuentan mas de 2000000?
select count(price) as "MAYOR A 2M"
from housing_clean
where price > 2000000;  -- sol 74

--6. cual es el ingreso promedio de las zonas
--   donde las viviendas cuestan mas de 2000000?
select avg(avg_area_income) as "ingreso promedio"
from housing_clean
where avg_area_income >2000000;   -- salio null

select *
from housing_clean

-- 7. se quiere estudiar las zonas mas ricas, 
--    mostrar ingreso promedio, poblacion, de may a men
select avg(avg_area_income)
from housing_clean  --68583.11 sera 80000 

select area_population as "poblacion", avg_area_income as "ingreso promedio"
from housing_clean
where avg_area_income > 80000
order by avg_area_income desc
limit 5;

-- 8. cual es el ingreso mas bajo regiustrado?
select avg_area_income
from housing_clean
order by avg_area_income asc
limit 1;  --17796.63

-- 9 y 10 \muestra las viviendas cuyo precio sea 
-- mayor al precio promedio? y escribe una consulta 
-- combinada?
select avg(price)
from housing_clean; --1232072.7 

select price, address
from housing_clean
where price > 1232073
order by price desc
limit 10;






