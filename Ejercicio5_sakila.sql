use sakila;
-- • Obtener la fecha más antigua de alquiler 
select min(rental_date)as fecha_mas_antigua from rental;
-- • Obtener el ID de actor más bajo 
select min(actor_id)as actor_bajo from actor;
-- • Obtener la duración mínima de una película 
select min(length) as duracion_minima from film;
-- • Obtener la fecha más reciente de alquiler 
select max(rental_date) as fecha_mas_reciente from rental;
-- • Obtener el ID de actor más alto 
select max(actor_id) as id_actor_alto from actor;
-- • Obtener la duración máxima de una película 
select max(length) as duracion_maxima from film;
-- • Contar el número total de actores 
select count(*) as total_actores from actor;
-- • Contar cuántas películas tienen clasificación PG 
select count(*) as cantidad_peliculas from film where rating="PG";
-- • Contar cuántos clientes hay en la tienda 1 
select count(*)as cantidad_clientes from customer where store_id="1";
-- • Sumar todos los pagos registrados 
select sum(amount) as total_pagos from payment;
-- • Sumar la duración total de todas las películas 
select sum(length) as duracion_total from film;
-- • Sumar todos los pagos de un cliente específico (ID 5)
select sum(amount) as todos_pagos from payment where customer_id="5";
-- • Calcular el promedio de duración de las películas 
select avg(length) promedio_duracion from film;
-- • Calcular el promedio de los pagos realizados 
select avg(amount) as promedio_pagos from payment;
-- • Calcular el promedio de duración de alquiler de las películas 
select avg(rental_duration) as duracion_alquiler from film;
-- • Mostrar nombres de actores con alias de nombre y apellido 
select first_name as nombre, last_name as apellido from actor;
-- • Mostrar la cantidad total de películas con un alias 
select count(*) as total_peliculas from film;
-- • Concatenar el nombre y apellido de los actores 
select concat(first_name," ", last_name) as nombre_y_apellido from actor;
-- • Concatenar el título de la película con su clasificación 
select concat(title," - ", rating) as titulo_clasificacion from film;
-- • Concatenar el nombre completo del cliente con su ID 
select concat(first_name," ",last_name," (id:",customer_id,")") as informacion_cliente from customer;
-- • Convertir todos los nombres de actores a mayúsculas 
select upper(first_name) as nombre_mayuscukas, upper(last_name) as apellido_mayusculas from actor;
-- • Convertir los nombres de las películas a mayúsculas 
select upper(title) as titulo_mayusculas from film;
-- • Convertir el nombre del país a mayúsculas
select upper(country) as pais_mayusculas from country;
-- • Convertir todos los nombres de actores a minúsculas 
select lower(first_name) as nombre_minusculas, lower(last_name) as apellido_minusculas from actor;
-- • Convertir los nombres de las películas a minúsculas 
select lower(title) as titulo_minusculas from film;
-- • Convertir el nombre del país a minúsculas 
select lower(country) as pais_minusculas from country;
-- • Obtener 5 películas saltando las primeras 10 en orden alfabético 
select title from film order by title limit 5 offset 10;
-- • Obtener 5 clientes saltando los primeros 15 en orden por apellido
select last_name, first_name from customer order by last_name limit 5 offset 15;
