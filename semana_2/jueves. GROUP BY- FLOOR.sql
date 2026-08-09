
-- Jueves -- FLOOR()

--Primer ejercicio
SELECT
    avg_area_number_of_bedrooms,
    FLOOR(avg_area_number_of_bedrooms) AS grupo
FROM housing_clean
LIMIT 20;

--Segundo ejercicio
SELECT
    FLOOR(avg_area_number_of_bedrooms) AS grupo_dormitorios,
    COUNT(*) AS cantidad
FROM housing_clean
GROUP BY FLOOR(avg_area_number_of_bedrooms)
ORDER BY grupo_dormitorios;

-- tercer ejercicio
''' CALCULAR EL PRECIO PROMEDIO POR GRUPO'''
SELECT
	FLOOR(avg_area_number_of_bedrooms) AS grupo_dormitorios,
	AVG(price) AS precio_promedio
FROM housing_clean
GROUP BY FLOOR(avg_area_number_of_bedrooms)
ORDER BY grupo_dormitorios;

-- Cuarto ejercicio
'''CONTAR VIVIENDAS SEGUN LA ANTIGUEDAD'''
SELECT 
	FLOOR(avg_area_house_age) AS grupo_antiguedad,
	COUNT(*) AS cantidad
FROM housing_clean
GROUP BY FLOOR(avg_area_house_age)
ORDER BY grupo_antiguedad;

-- quinto ejercicio
'''PRECIO PROMEDIO SEGUN ANTIGUEDAD'''
SELECT
    FLOOR(avg_area_house_age) AS grupo_antiguedad,
    AVG(price) AS precio_promedio
FROM housing_clean
GROUP BY FLOOR(avg_area_house_age)
ORDER BY grupo_antiguedad;

-- sexto ejercicio
'''HABITACIONS'''
SELECT
    FLOOR(avg_area_number_of_rooms) AS grupo_habitaciones,
    COUNT(*) AS cantidad,
    AVG(price) AS precio_promedio
FROM housing_clean
GROUP BY FLOOR(avg_area_number_of_rooms)
ORDER BY grupo_habitaciones;
	
-- PRACTICANDO
SELECT *
FROM housing_clean
'''Ejercicio 1
Muestra el valor original de avg_area_number_of_bedrooms
	y su alor con FLOOR().'''
SELECT avg_area_number_of_bedrooms,
	FLOOR(avg_area_number_of_bedrooms) AS nuevo_valor
FROM housing_clean

'''Ejercicio 2
Cuenta cuántas viviendas hay por grupo de dormitorios.'''
SELECT FLOOR(avg_area_number_of_bedrooms) AS grupo_de_dormitorios,
	COUNT(*) AS cantidad_de_viviendas
FROM housing_clean
GROUP BY FLOOR(avg_area_number_of_bedrooms)
ORDER BY grupo_de_dormitorios;

'''Ejercicio 3
Calcula el precio promedio por grupo de dormitorios.'''
SELECT FLOOR(avg_area_number_of_bedrooms) AS grupo_de_dormitorios,
	AVG(price) AS precio_promedio
FROM housing_clean
GROUP BY FLOOR(avg_area_number_of_bedrooms)
ORDER BY grupo_de_dormitorios;

'''Ejercicio 4
Cuenta cuántas viviendas hay por grupo de antigüedad.'''
SELECT FLOOR(avg_area_house_age) AS grupo_segun_antiguedad,
	COUNT(*) AS cantidad_de_viviendas
FROM housing_clean
GROUP BY FLOOR(avg_area_house_age)
ORDER BY grupo_segun_antiguedad;

'''Ejercicio 5
Obtén el precio promedio por grupo de antigüedad.'''
SELECT FLOOR(avg_area_house_age) AS grupo_segun_antiguedad,
	AVG(price) AS precio_promedio
FROM housing_clean
GROUP BY FLOOR(avg_area_house_age)
ORDER BY grupo_segun_antiguedad;

'''Ejercicio 6 (Desafío)
En una sola consulta, muestra:
Grupo de habitaciones (FLOOR(avg_area_number_of_rooms)).
Cantidad de viviendas.
Precio promedio.
Precio máximo.
Precio mínimo.'''
SELECT FLOOR(avg_area_number_of_rooms) AS grupo_de_habitaciones,
	COUNT(*) AS cantidad_habitaciones,
	AVG(price) AS precio_promedio,
	MAX(price),
	MIN(price)
FROM housing_clean
GROUP BY FLOOR(avg_area_number_of_rooms)
ORDER BY  grupo_de_habitaciones;

'''¿Qué grupo de dormitorios tiene el precio 
	promedio más alto?'''
SELECT FLOOR(avg_area_number_of_bedrooms) AS grupo_de_dormitorios,
	AVG(price) AS precio_promedio
FROM housing_clean
GROUP BY FLOOR(avg_area_number_of_bedrooms)
ORDER BY grupo_de_dormitorios DESC
LIMIT 1;

