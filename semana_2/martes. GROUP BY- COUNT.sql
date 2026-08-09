-- martes: Count and Group by

--Situacion de Trabajo:
SELECT -- quiero mostrar
avg_area_number_of_bedrooms,
COUNT(*) AS cantidad -- count(*) cuantas viviendas tiene
FROM housing_clean 
GROUP BY avg_area_number_of_bedrooms
ORDER BY avg_area_number_of_bedrooms;

-- Practica
-- contar cuantos registos existen por (promedio 
-- de departamentos por are)
SELECT avg_area_number_of_bedrooms,
COUNT(*) AS cantidad
FROM housing_clean
GROUP BY avg_area_number_of_bedrooms
ORDER BY cantidad DESC
-- LOS GRUPOS MAS FRECUENTES
LIMIT 2;
-- TIENE MUCHOS GRUPOS COMO 250

-- contar cuantos registros existen por (promedio 
-- de antiguedad de la casa)
SELECT avg_area_house_age,
COUNT(*) AS cantidad 
FROM housing_clean
GROUP BY avg_area_house_age
ORDER BY cantidad DESC;
-- NO SE PUEDE LIMITAR POR QUE TODOS SON 1


-- Contar cuántos registros existen por(Promedio 
-- de superficie y numero de habitaciones)
SELECT avg_area_number_of_rooms,
COUNT(*) AS cantidad 
FROM housing_clean
GROUP BY avg_area_number_of_rooms
ORDER BY avg_area_number_of_rooms DESC;
-- NO SE PUEDE LIMITAR POR QUE TODOS SON 1


SELECT
    avg_area_number_of_bedrooms,
    COUNT(*) AS cantidad
FROM housing_clean
GROUP BY avg_area_number_of_bedrooms
ORDER BY cantidad DESC
LIMIT 2;

