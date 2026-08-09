-- Semana2 Miercoles: 
-- AVG() + GROUP BY

SELECT 
	avg_area_number_of_bedrooms,
	COUNT(*) AS cantidad
FROM housing_clean
GROUP BY avg_area_number_of_bedrooms;

-- hoy se preguntara en vez de cuanto hay
-- preguntaremos cuanto es el promedio.

"""Pregunta :Quiero saber si las zonas con 
mayor promedio de dormitorios tienen 
viviendas más caras."""
SELECT 
	avg_area_number_of_bedrooms, 
	AVG(price) AS precio_promedio
FROM housing_clean
GROUP BY avg_area_number_of_bedrooms
ORDER By avg_area_number_of_bedrooms;
-- RESULTADO: al contrario menos avitaciones 
-- mas precio promedio, que raro no?

'''CONSULTA: Las zonas con mayor antigüedad 
tienen viviendas más caras '''
SELECT avg_area_house_age,
	AVG(price) AS precio_promedio
FROM housing_clean
GROUP BY avg_area_house_age
ORDER BY avg_area_house_age;
-- no hay cuerencia los promedios de anos 
-- son completa mente diferentes por lo que 
-- da muchos resultados.

'''Las zonas con más habitaciones tienen un 
precio promedio mayor'''
SELECT
    avg_area_number_of_rooms,
    AVG(price) AS precio_promedio
FROM housing_clean
GROUP BY avg_area_number_of_rooms
ORDER BY avg_area_number_of_rooms;
-- igual da N resultados no agrupa por que son 
-- diferentes.

-- ejercicios 1
'''¿Cuál es el precio promedio para cada valor de 
avg_area_number_of_bedrooms?'''
SELECT avg_area_number_of_bedrooms,
	AVG(price) as precio_promedio
FROM housing_clean
GROUP BY avg_area_number_of_bedrooms
ORDER BY precio_promedio DESC;
''' 1. que el promedio de avitaciones de aria 
solo da 255 resultados.
2. si que mientras mas avitaciones mas caro es.
3. parece aumetar miestras mas avitaciones hay 
pero hay varios casos do de no se cumple esto.
4. si puede ayudar
5. necesitamos otra base de datos'''

-- ejercicio 2 
'''¿Cuál es el precio promedio según la antigüedad 
promedio de la zona?'''
SELECT avg_area_house_age,
	AVG(price) as precio_promedio
FROM housing_clean
GROUP BY avg_area_house_age
ORDER BY precio_promedio DESC;
'''1. los anos promedio y el precio promedio segun 
los anos de atiguedad.
2. no noto alguna tendencia ya que los catos de los anos 
varian por completo se puede tener casas muy viejas 
y caras, nuevas y caras.
3. varia mucho.
4. no me pare util la agrupacion
5. taves tendriamos que sacar promedios de los anos
de antiguedad para despues sacar otro del precio 
de la casa.'''

-- ejercicio 3
'''¿Cuál es el precio promedio según el promedio 
de habitaciones?'''
SELECT avg_area_number_of_rooms,
	AVG(price) as precio_promedio
FROM housing_clean
GROUP BY avg_area_number_of_rooms
ORDER BY precio_promedio DESC;
''' noto lo mismo que en el ejercico 2'''

select *
from housing_clean