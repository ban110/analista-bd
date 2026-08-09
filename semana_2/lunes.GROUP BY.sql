-- Grouo by 
SELECT
avg_area_number_of_bedrooms, AVG(price)
from housing_clean
GROUP BY avg_area_number_of_bedrooms
LIMIT 10;


-- ejercico mejor 
SELECT avg_area_number_of_bedrooms, COUNT(*) AS cantidad_casas
FROM housing_clean
GROUP BY avg_area_number_of_bedrooms
ORDER BY avg_area_number_of_bedrooms;