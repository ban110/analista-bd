-- 3ra SEMANA: ORDER BY y registros extremos

-- order by, asc: va de menor a mayor
select price
from housing_clean
order by price asc
limit 10;

--order by desc: va de mayor a menor
select price
from housing_clean
order by price desc;

-- ejemplos:
select price
from housing_clean
order by price desc
limit 10;
-- Muestrame las 10 casas mas baratas
select price
from housing_clean
order by price asc
limit 10;
-- ecuentra las viviendas mas caras?
select address, price
from housing_clean
order by price desc
limit 10;
-- las viviendas mas varatas?
select address, price
from housing_clean
order by price asc
limit 5;



