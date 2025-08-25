use sakila;

-- Calcule el monto de las rentas de cada empleado con durante el mes de mayo 
select staff_id, sum(amount)as monto_rentas 
from payment 
where  payment_date between "2005-05-01" and "2005-05-31" 
group by staff_id;
-- Calcule el promedio de los pagos por cada mes 
select month(payment_date) as fecha, avg(amount) as pago_promedio
from payment
group by month(payment_date);
-- Calcule el promedio de los pagos de cada cliente
select customer_id, avg(amount) as pago_promedio
from payment
group by customer_id;
-- Calcule el promedio de los pagos de cada día de la semana 
select dayname(payment_date) as semana, avg(amount) as pago_promedio
from payment
group by dayname(payment_date);
-- Calcule cuantas rentas tiene cada cliente 
select customer_id as cliente_id, count(*) as cantidad_rentas
from rental
group by cliente_id;
-- Calcule cuantas rentas tiene cada empleado 
select staff_id as empleado_id, count(*) as cantidad_rentas
from rental
group by empleado_id;
-- Calcule cuantos clientes tiene cada tienda 
select store_id as tienda_id, count(*) as cantidad_clientes
from customer
group by tienda_id;
-- Calcule cuantas películas tiene cada categoría de rating
select rating as clasificacion, count(*) as cantidad_peliculas
from film
group by clasificacion;
-- Calcule cuantas ciudades están registradas por país 
select country_id as pais_id, count(*) as cantidad_ciudades
from city
group by pais_id;
-- Calcule cuantas películas hay en cada tienda 
select store_id as tienda_id, count(*) as cantidad_peliculas
from inventory
group by tienda_id;
-- Calcule el monto total de pagos de cada cliente
select customer_id as cliente_id, sum(amount) as monto_total
from payment
group by cliente_id;
-- Liste los empleados que han generado pagos con un monto total mayor a $100
select staff_id as empleado_id, sum(amount) as monto_total
from payment
group by empleado_id
having monto_total > 100;
-- Calcule el número de pagos realizados por cada cliente en el mes de junio
select customer_id as cliente_id, count(*) as pagos_junio
from payment
where month(payment_date) = 6
group by cliente_id;
-- Calcule la cantidad de películas por cada duración de renta (rental_duration)
select rental_duration as duracion_renta, count(*) as cantidad_peliculas
from film
group by duracion_renta;
-- Calcule la cantidad total de pagos recibidos cada año
select year(payment_date) as anio, sum(amount) as monto_total
from payment
group by anio;
-- Calcule el monto total de pagos por cada día de la semana
select dayname(payment_date) as dia_semana, sum(amount) as monto_total
from payment
group by dia_semana;
-- Liste los días donde el total de pagos fue mayor a $500
select date(payment_date) as dia, sum(amount) as monto_total
from payment
group by dia
having monto_total > 500;
-- Calcule cuántas películas hay en cada duración (length) específica
select length as duracion, count(*) as cantidad_peliculas
from film
group by duracion;
-- Calcule la cantidad de pagos realizados en cada tienda
select staff_id, count(payment_id) as total_pagos
from payment
group by staff_id;

-- Calcule el monto total de pagos por cada cliente, pero solo para aquellos que han realizado más de 5 pagos
select customer_id as cliente_id, sum(amount) as monto_total
from payment
group by cliente_id
having count(*) > 5;
-- Calcule el número de películas según su clasificación (rating)
select rating as clasificacion, count(*) as cantidad_peliculas
from film
group by clasificacion;
-- Liste los clientes que han realizado pagos con un monto promedio mayor a $5
select customer_id as cliente_id, avg(amount) as promedio_pago
from payment
group by cliente_id
having promedio_pago > 5;
-- Calcule la cantidad de películas en cada duración de renta (rental_duration) mayor a 5 días
select rental_duration as duracion_renta, count(*) as cantidad_peliculas
from film
where rental_duration > 5
group by duracion_renta;
-- Calcule el total de pagos recibidos por cada mes, pero solo los meses con más de 100 pagos
select date_format(payment_date, "%Y-%m-%d") as mes, count(payment_id) as total_pagos
from payment
group by mes
having total_pagos > 100;
-- Liste las clasificaciones de películas (rating) que tienen más de 200 películas registradas
select rating as clasificacion, count(*) as cantidad_peliculas
from film
group by clasificacion
having cantidad_peliculas > 200;
