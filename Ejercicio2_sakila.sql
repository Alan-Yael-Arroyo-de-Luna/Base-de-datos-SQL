 use sakila;
-- Liste los registros de la tabla de actor que tienen first_name=‘PENELOPE’
select * from actor where first_name ="PENELOPE";
-- Liste los registros de la tabla de actor que tienen last_name=‘DAVIS’
select * from actor where first_name ="DAVI";
-- Liste todos los registros y campos de la tabla country con country_id=10
select * from country where country_id =10;
-- Liste todos los registros y campos de la tabla category con category_id=15
select * from category where category_id =15;
-- Liste todos los registros y campos de la tabla language con language_id=5
select * from language where language_id =5;
-- Liste los registros de la tabla de actor que tienen letra ‘A’ en el first_name
select * from actor where first_name LIKE '%A%';
-- Liste los registros de la tabla de actor donde el first_name comienza con letra ‘A’
select * from actor where first_name LIKE 'A%';
-- Liste los registros de la tabla de actor donde el first_name termina con letra ‘A’
select * from actor where first_name LIKE '%A';
-- Liste los registros de la tabla category donde el id_category es 1,3 o 5
select * from category where category_id in (1,3,5);
-- Liste los registros de la tabla de actor que tienen last_name=‘DAVIS’,‘JONES’ O ‘SMITH’
select * from actor where last_name in ('DAVIS', 'JONES', 'SMITH');
-- Liste todos los registros y campos de la tabla country con country_id=1 o 5 o 7 o 11 o 13
select * from country where country_id in (1,5,7,11,13);
-- Liste todos los registros y campos de la tabla category con category_id>5
select * from category where category_id>5;
-- Liste todos los registros y campos de la tabla language con language_id es mayor a 5 y menor a 10
select * from language where language_id>5 and language_id<10;
-- Liste todos los registros de la tabla actor donde el first_name comienza con la letra "J".
select * from actor where first_name LIKE 'J%';
-- Liste todos los registros de la tabla film donde el título contiene la palabra "LOVE".
select * from film where title in ('%LOVE%');
-- Liste todos los actores cuyo actor_id está entre 20 y 30.
select * from actor where actor_id between'20' AND '30';
-- Muestre todas las películas cuyo rental_rate está entre 2.99 y 4.99.
select * from  film where rental_rate between'2.99' and '4.99';
-- Liste los registros de la tabla customer donde el store_id sea 1 o 2.
select * from customer where store_id in ('1', '2');
-- Muestre los registros de la tabla film donde el rating sea "G", "PG" o "PG13".
select * from film where rating in ('G', 'PG', 'PG13');
