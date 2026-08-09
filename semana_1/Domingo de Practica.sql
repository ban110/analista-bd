-- ejercicio 1
SELECT address
FROM housing_clean

--ejercicio 2
SELECT address
FROM housing_clean
LIMIT 20;

-- ejercicios 3
SELECT address, price 
FROM housing_clean
ORDER BY price DESC
LIMIT 5;

-- ejercicio 4
SELECT count(*)
FROM housing_clean 
where price > 1500000

-- ejercicio 5
SELECT AVG(avg_area_income) AS ingreso_promedio
FROM housing_clean
WHERE price > 2000000



