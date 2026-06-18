select *
from housing

select "Price"
from housing
limit 10;

select column_name
from information_schema.columns
where table_name = 'housing';


-- crear una tabla de trabajo 
create table housing_clean as select *
from housing;

select *
from housing_clean
limit 5;

select * 
from housing_clean
limit 5;