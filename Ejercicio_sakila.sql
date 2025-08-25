Practica (base de datos de sakila).
use sakila;
-- Liste todos los registros y campos de la tabla country 
select * from country;
-- Liste todos los registros y campos de la tabla category 
select * from category;
-- Liste todos los registros y campos de la tabla language 
select * from language;
-- Liste todos los registros y los campos country_id y country de la tabla country 
select country_id,country from country;
-- Liste todos los registros y el campo name  de la tabla category
select name from category;
-- Liste todos los registros y los campos language_id y name  de la tabla language 
select language_id,name from language;
-- Liste todos los registros y campos de la tabla country ordenado por last_update de forma descendente 
select * from country order by last_update desc;
-- Liste todos los registros y campos de la tabla category name de forma descendente 
select * from category order by name desc;
-- Liste todos los registros y campos de la tabla language ordenado por last_name de forma descendente 
select * from language order by name desc;
-- Liste todos los campos de los registros no duplicados en el campo first_name de la tabla actor 
select distinct first_name from actor;
