use sakila;
-- Liste los registros de la tabla de actor con actor_id entre 10 y 20 o entre 30 y 40 o entre 50 y 60
select * from actor where (actor_id between 10 and 20) or (actor_id between 30 and 40) or (actor_id between 50 and 60);
-- Liste los registros de la tabla de actor cuyo nombre es ‘Carmen’ o que se llama ‘PENELOPE’ con apellido ‘GUINES’
select * from actor where (first_name like"CARMEN" and last_name like"GUINES" ) OR (first_name like"PENELOPE" and last_name like "GUINES");
-- Lista los registros de la tabla actor cuyo nombre comienza con ‘A’, ‘B’, ‘H’, ‘J’ ordenado por nombre
select * from actor where (first_name like "A%") or (first_name like "B%") or (first_name like "H%") or (first_name like "J%") order by first_name;
-- Lista el identificador, titulo y descripción de la tabla film cuyo titulo contenga “DINOSAUR” o “CRAFT”
select film_id ,title, description from film where title like"%DINOSAUR%" OR title like "%CRAFT%";
-- Lista los registros de la table  film con rating ="G" o "PG“ y con valor de renta menor o igual a 1.5  ordenado por descendentemente por el valor de renta
select * from film where rating in ("G", "PG") and rental_rate <=1.5 order by rental_rate desc;
-- Lista los registros de la table  film con duración de la renta mayor a 3 días y costo de renta menor a 3 dólares ordenada ascendente por el costo de renta
select *from film where rental_duration= 3 and rental_rate<3 order by rental_rate asc;
-- Obtener todos los clientes de la tienda 1 que tengan un apellido que empiece con 'A' o 'B'.
select * from customer where store_id =1 and (last_name like"A%" or last_name like "B%");
-- Obtener todas las películas que sean de clasificación 'PG' o 'G' y tengan una duración mayor a 100 minutos.
select *from film where (rating="PG" or rating="G")and (length>100);
-- Obtener todos los pagos realizados por clientes con un monto entre 5 y 10 dólares, excluyendo aquellos que pagaron exactamente 7.
select * from payment where amount between 5 and 10 and amount<>7;
-- Obtener los actores cuyos nombres comienzan con 'M' y que no tengan un apellido que comience con 'S'.
select *from actor where first_name like "M%" and last_name not like "S%";
-- Obtener los clientes que tienen una dirección en la tabla address, pero que no están activos.
select * from customer where address_id is not null and active =0;
-- Obtener todos los alquileres realizados en el año 2005, excepto aquellos hechos en diciembre.
select * from rental where rental_date between "2005-01-01" and "2005-11-30" and not ( rental_date>"2005-12-01" and rental_date<"2005-12-31");
