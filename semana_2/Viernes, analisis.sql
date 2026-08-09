-- VIERNES: casos practicos

'''SE REALIZARAN TRABAJOS COMO SI YA FUERAMOS 
PROFECIONALES EN ANALISIS'''

-- CASO 1 
'''Como se destribuyen las viviendas segun el 
numero promedio de dormitorios?'''
SELECT *
FROM housing_clean

SELECT COUNT(*) AS cantidad_de_viviendas,
	FLOOR(avg_area_number_of_bedrooms) AS grupo_dormitorios
FROM housing_clean
GROUP BY FLOOR(avg_area_number_of_bedrooms) 
ORDER BY cantidad_de_viviendas DESC;
"""1. Cual es el grupo mas frecuente: el grupo 3
de 3 cormitorios tiene 1508 viviendas por ende 
es el mas frecuente.
2. que la malloria de las casas tiene unos 3 
dormitorios"""

-- CASO 2: precio promedio por grupo
'''Que grupo de dormitorios tiene el precio promedio
mas alto?'''
SELECT 
	FLOOR(avg_area_number_of_bedrooms) AS grupo_dormitorios,
	AVG(price) AS precio_promedio
FROM housing_clean
GROUP BY FLOOR(avg_area_number_of_bedrooms)
ORDER BY precio_promedio DESC;
'''
1. si que los las casas con mas abitaciones tiene un
mayor precio.
2. que mientras mas abitaciones hay son mas carras las
casas'''

-- CASO 3: ANALISIS DE ANTIGUEDAD
'''¿Cómo se distribuyen las viviendas según la 
antigüedad promedio?'''
SELECT 
	FLOOR(avg_area_house_age) AS grupo_antigudad,
	COUNT(*) AS cantidad_viviendas,
	AVG(price) AS precio_promedio
FROM housing_clean
GROUP BY FLOOR(avg_area_house_age)
ORDER BY precio_promedio DESC;
'''
1. los grupos con atiguedad de 6 y 5 son los que tiene
una gran cantidad de casas, el grupo 5 es el manor 
con 1749.
2. si miestras mas atigua la casa mas cara es.
'''

-- CASO 4: HABITACIONES
'''¿Qué grupo de habitaciones tiene las viviendas más 
caras?'''
SELECT 
	FLOOR(avg_area_number_of_rooms) AS grupo_abitaciones,
	COUNT(*) AS cantidad_casas,
	AVG(price) AS precio_promedio,
	MAX(price) AS precio_max,
	MIN(price) AS precio_min
FROM housing_clean
GROUP BY FLOOR(avg_area_number_of_rooms)
ORDER BY precio_promedio DESC;
'''
1. segun la pregunta que nos hace de las avitaciones 
mas caras, se nota que las casas con mas abitaciones 
como el 10 y 9 son las mas valiosas o mas caras.
2. que a mayor cantidad de avitaciones es mas caro 
la casa, y se nota tambien que las viviendas con 7 y 6
avitaciones son las que mas cantidad de casas hay.'''

-- CASO 5: Busqueda de viviendas premiun
'''
Quiero ver únicamente las viviendas con un precio 
superior a 2 millones.'''
SELECT
	address AS direccion,
	price AS precio,
	avg_area_number_of_rooms AS habitaciones,
	avg_area_number_of_bedrooms AS dormitorios
FROM housing_clean
WHERE price > 2000000
ORDER BY precio DESC;
SELECT
	COUNT(*) AS cantidad_de_viviendas
FROM housing_clean
WHERE price > 2000000;
'''
1. segun el analisis hay como 74 viviendas con el
precio mayor a 2M.
2. los datos varian mucho, pero se puede notar
algo no tan claro como que miestras mas avitaciones
es mas cara la cas pero no en todos los casos.
'''

-- CASO 6: DESAFIO FINAL
SELECT
	FLOOR(avg_area_number_of_bedrooms) AS grupo_dormitorios,
	COUNT(*) AS cantidad_viviendas,
	AVG(price) AS precio_promedio,
	MAX(price) AS precio_MAX,
	MIN(price) AS precio_MIN
FROM housing_clean
GROUP BY FLOOR(avg_area_number_of_bedrooms)
ORDER BY cantidad_viviendas DESC;
'''
1. que el grupo de dormitrios 3 y 4, tienen mayor
catidad de casas.
2. son 2 grupos la 3 y 4, siendo superior el 3 
por unas 60 casas mas o menos
3. se consentran en los grupos de dormitorios 6 y
5
4. que mientras mas avitaciones es mas caro, que 
hay mayor consentracions de casas con 3 y 4 
dormitorios.
5. para mi es muy general agrupar 50000 datos en 
solo 5 grupos.
'''

	
	