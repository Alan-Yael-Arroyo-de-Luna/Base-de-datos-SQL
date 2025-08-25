use sakila;


-- 1. Muestra los títulos de todas las películas junto con el nombre de la categoría a la que pertenecen.
create view vista_peliculas_categorias as
select film.title, category.name 
from film
join film_category on film.film_id = film_category.film_id
join category on film_category.category_id = category.category_id;




-- 2. Lista todas las películas con el idioma en que están habladas. Si alguna película no tiene idioma, muestra "NULL".
create view vista_peliculas_idioma as
select film.title, ifnull(language.name, 'NULL') as language_spoken
from film
left join language on film.language_id = language.language_id;


-- 3, Muestra todas las categorías, y si tienen películas, el número de películas en esa categoría. Si no tienen, muestra 0.
create view vista_categorias_peliculas as
select category.name, count(film_category.film_id) as num_movies
from category
left join film_category on category.category_id = film_category.category_id
group by category.name;


-- 4. Lista todos los clientes y cuánto dinero han pagado en total. Si no han hecho pagos, muestra 0.
create view vista_clientes_pagos as
select customer.customer_id, customer.first_name, customer.last_name, ifnull(sum(payment.amount), 0) as total_paid
from customer
left join payment on customer.customer_id = payment.customer_id
group by customer.customer_id;


-- 5. Muestra todas las direcciones y, si hay una tienda en esa dirección, muestra su ID.
create view vista_direcciones_tiendas as
select address.address, ifnull(store.store_id, 'NULL') as store_id
from address
left join store on address.address_id = store.address_id;


-- 6. Muestra la fecha de renta y el título de la película que fue rentada.
create view vista_rentas_peliculas as
select rental.rental_date, film.title
from rental
join inventory on rental.inventory_id = inventory.inventory_id
join film on inventory.film_id = film.film_id;


-- 7. Lista todos los empleados y la tienda en la que trabajan. Si algún empleado no tiene tienda asignada, muestra NULL.
create view vista_empleados_tienda as
select staff.staff_id, staff.first_name, staff.last_name, ifnull(store.store_id, 'NULL') as store_id
from staff
left join store on staff.store_id = store.store_id;


-- 8. Muestra todas las ciudades y la cantidad de clientes que viven en ellas. Si no hay clientes, muestra 0.
create view vista_ciudades_clientes as
select city.city, count(customer.customer_id) as num_customers
from city
left join address on city.city_id = address.city_id
left join customer on address.address_id = customer.address_id
group by city.city;




-- 9. Lista los clientes junto con las películas que han rentado.
create view vista_clientes_rentas as
select customer.customer_id, customer.first_name, customer.last_name, film.title
from customer
join rental on customer.customer_id = rental.customer_id
join inventory on rental.inventory_id = inventory.inventory_id
join film on inventory.film_id = film.film_id;


-- 10. Muestra todas las películas y cuántas veces han sido rentadas. Incluye las que nunca se han rentado.
create view vista_peliculas_rentas as
select film.title, count(rental.rental_id) as times_rented
from film
left join inventory on film.film_id = inventory.film_id
left join rental on inventory.inventory_id = rental.inventory_id
group by film.title;


-- 11. Muestra todos los actores junto con la cantidad de películas en las que han actuado. Si un actor no ha actuado en ninguna película, mostrar 0.
create view vista_actores_peliculas as
select actor.actor_id, actor.first_name, actor.last_name, count(film_actor.film_id) as num_movies
from actor
left join film_actor on actor.actor_id = film_actor.actor_id
group by actor.actor_id;


-- 12. Muestra todas las tiendas, incluso si no tienen empleados asignados, junto con la cantidad de empleados que trabajan en cada una.
create view vista_tiendas_empleados as
select store.store_id, count(staff.staff_id) as num_employees
from store
left join staff on store.store_id = staff.store_id
group by store.store_id;


-- para ver las vistas al final.
SELECT * FROM vista_peliculas_categorias LIMIT 1000;


SELECT * FROM vista_peliculas_idioma LIMIT 1000;


SELECT * FROM vista_categorias_peliculas LIMIT 1000;


SELECT * FROM vista_clientes_pagos LIMIT 1000;


SELECT * FROM vista_direcciones_tiendas LIMIT 1000;


SELECT * FROM vista_rentas_peliculas LIMIT 1000;


SELECT * FROM vista_empleados_tienda LIMIT 1000;


SELECT * FROM vista_ciudades_clientes LIMIT 1000;


SELECT * FROM vista_clientes_rentas LIMIT 1000;


SELECT * FROM vista_peliculas_rentas LIMIT 1000;


SELECT * FROM vista_actores_peliculas LIMIT 1000;


SELECT * FROM vista_tiendas_empleados LIMIT 1000;
---------------------------------------------------
use sakila;
-- Muestra los títulos de las películas que tienen la misma duración que la película 'ALIEN CENTER'.
create view vista_peliculas_misma_duracion as
select title
from film 
where length = (
   select length
   from film
   where title = 'ALIEN CENTER'
);

-- Muestra los nombres de los clientes que han hecho al menos un pago mayor a 5 dólares. 
create view vista_clientes_pagos_mayores as
select concat(first_name, ' ', last_name) as nombres
from customer 
where customer_id in (
   select customer_id
   from payment
   where amount > 5
);

-- Muestra los títulos de las películas que tienen el mismo precio de renta que la película 'ZOOLANDER FICTION'.
create view vista_peliculas_mismo_precio as
select title 
from film 
where rental_rate = (
   select rental_rate 
   from film 
   where title = 'ZOOLANDER FICTION'
);

-- Muestra los nombres de los actores que actuaron en la película 'GHOSTBUSTERS ELF'.
create view vista_actores_ghostbusters as
select concat(first_name, ' ', last_name) as nombres
from actor 
where actor_id in (
   select actor_id
   from film_actor
   where film_id = (
      select film_id
      from film
      where title = 'GHOSTBUSTERS ELF'
   )
);

-- Muestra las películas cuya duración es mayor al promedio de todas las películas.
create view vista_peliculas_mayor_promedio as
select title
from film
where length > (
   select avg(length)
   from film
);
-- Lista los nombres de los clientes que han realizado al menos un pago. 
create view vista_clientes_con_pagos as
select concat(first_name, ' ', last_name) as nombres
from customer 
where customer_id in (
   select distinct customer_id
   from payment
);

-- Muestra los títulos de las películas que nunca han sido rentadas. 
create view vista_peliculas_no_rentadas as
select title
from film
where film_id not in (
   select film_id
   from inventory
   where inventory_id in (
      select inventory_id
      from rental
   )
);

-- Muestra el nombre de las categorías que tienen más de 50 películas. 
create view vista_categorias_mas_50 as
select name
from category
where category_id in (
   select category_id
   from film_category
   group by category_id
   having count(film_id) > 50
);

-- Muestra los nombres de los empleados que trabajan en la tienda que tiene más películas en inventario. 
create view vista_empleados_tienda_mas_peliculas as
select concat(first_name, ' ', last_name) as nombres
from staff
where store_id = (
   select store_id
   from inventory
   group by store_id
   order by count(*) desc
   limit 1
);

-- Muestra los títulos de las películas que tienen el mismo rating que la película 'ACADEMY DINOSAUR'. 
create view vista_peliculas_mismo_rating as
select title
from film
where rating = (
   select rating
   from film
   where title = 'ACADEMY DINOSAUR'
);

-- Muestra el nombre de los actores que han participado en más de 20 películas. 
create view vista_actores_mas_20_peliculas as
select concat(first_name, ' ', last_name) as nombres
from actor
where actor_id in (
   select actor_id
   from film_actor
   group by actor_id
   having count(film_id) > 20
);

-- Muestra los títulos de las películas que tienen el mismo costo de reposición que la película 'CRUSADE HONEY'.
create view vista_peliculas_mismo_costo as
select title
from film
where replacement_cost = (
   select replacement_cost
   from film
   where title ='CRUSADE HONEY'
);

-- para ver las vistas al final.

SELECT * FROM vista_peliculas_misma_duracion LIMIT 1000;

SELECT * FROM vista_clientes_pagos_mayores LIMIT 1000;

SELECT * FROM vista_peliculas_mismo_precio LIMIT 1000;

SELECT * FROM vista_actores_ghostbusters LIMIT 1000;

SELECT * FROM vista_peliculas_mayor_promedio LIMIT 1000;

SELECT * FROM vista_clientes_con_pagos LIMIT 1000;

SELECT * FROM vista_peliculas_no_rentadas LIMIT 1000;

SELECT * FROM vista_categorias_mas_50 LIMIT 1000;

SELECT * FROM vista_empleados_tienda_mas_peliculas LIMIT 1000;

SELECT * FROM vista_peliculas_mismo_rating LIMIT 1000;

SELECT * FROM vista_actores_mas_20_peliculas LIMIT 1000;

SELECT * FROM vista_peliculas_mismo_costo LIMIT 1000;
------------------------------------------------
-- TIENDA DEPARTAMENTAL
use tienda_departamental;
-- 1: Cliente con mayor número de ventas.
create view vista_cliente_mayor_ventas as
select nombre 
from cliente
where id_cliente = (
   select id_cliente
   from ventas
   group by id_cliente
   order by sum(cantidad_ventas) desc
   limit 1
);

-- 2: Artículos más caros por encima del promedio.
create view vista_articulos_caros_promedio as
select nombre, precio
from articulo
where precio > (
   select avg(precio)
   from articulo
);

-- 3: Artículos que se han vendido y cual era su precio.
create view vista_articulos_vendidos as
select nombre, precio
from articulo
where id_articulo in (
   select id_articulo
   from ventas
);

--  4: Articulo mas caro de todos.
create view vista_articulo_mas_caro as
select nombre, precio
from articulo 
where precio = (
   select max(precio)
   from articulo
);

-- 5: Nombre de los clientes que han realizado mas de una compra.
create view vista_clientes_compras as
select nombre 
from cliente
where id_cliente in (
   select distinct id_cliente
   from ventas
);

-- Para ver las vistas al final.

-- 1: Cliente con mayor número de ventas
SELECT * FROM vista_cliente_mayor_ventas;

-- 2: Artículos más caros por encima del promedio
SELECT * FROM vista_articulos_caros_promedio;

-- 3: Artículos que se han vendido y cuál era su precio
SELECT * FROM vista_articulos_vendidos;

-- 4: Artículo más caro de todos
SELECT * FROM vista_articulo_mas_caro;

-- 5: Nombre de los clientes que han realizado más de una compra
SELECT * FROM vista_clientes_compras;
----------------------------------------------------
-- Liga de futbol
USE liga_futbol;
-- 1: NOMBRE DE LOS EQUIPOS QUE HAN JUGADO EL PROMEDIO DE LOS PARTIDOS
create view vista_equipos_mayor_promedio as
select nombre
from equipo
where partidos_ganados > (
   select avg(partidos_ganados)
   from equipo
);

-- 2: Nombre del los equipo con mas partidos ganados.
create view vista_equipo_mas_partidos as
select nombre, partidos_ganados
from equipo
where partidos_ganados = (
   select max(partidos_ganados)
   from equipo
);

-- 3: Precio superior al promedio de el costo de un arbitro.
create view vista_arbitros_caros as
select nombre, precio
from arbitro
where precio > (
   select avg(precio)
   from arbitro
);

-- 4: Edad y ombre del jugador con mas partidos ganados.
create view vista_jugador_mas_partidos as
select nombre, edad
from jugador
where id_jugador = (
   select id_jugador
   from jugador
   order by id_jugador desc
   limit 1
);

-- 5:Edad promedio de los jugadores de futbol.
create view vista_edad_promedio_jugadores as
select avg(edad) as edad_promedio
from jugador
where edad in (
   select edad
   from jugador
);


-- Para ver las vistas al final.

-- 1: Nombre de los equipos que han jugado más que el promedio de partidos
SELECT * FROM vista_equipos_mayor_promedio;

-- 2: Nombre de los equipos con más partidos ganados
SELECT * FROM vista_equipo_mas_partidos;

-- 3: Árbitros con precio superior al promedio
SELECT * FROM vista_arbitros_caros;

-- 4: Edad y nombre del jugador con más partidos ganados
SELECT * FROM vista_jugador_mas_partidos;

-- 5: Edad promedio de los jugadores de fútbol
SELECT * FROM vista_edad_promedio_jugadores;
-------------------------------------------------------
-- ESCUELA
USE escuela;
-- 1 :Nombre de los maestros con 5 años de experiencia en "Matematicas aplicadas".
create view vista_maestros_experiencia_matematicas as
select nombre, especialidad, años_experiencia 
from maestro
where id_maestro in (
   select id_maestro
   from materia
   where nombre = 'Matemáticas Aplicadas'
);


-- 2: Nombre de las materias que tienen asignado un maestro con especialidad en "Ciberseguridad".
create view vista_materias_maestros_ciberseguridad as
select nombre, id_maestro
from materia
where id_maestro in (
   select id_maestro
   from maestro
   where especialidad = 'Ciberseguridad'
);


-- 3: Nombre de los estudiantes que cursan materias en el horario de "08:00-09:00".
create view vista_estudiantes_horario as
select nombre
from estudiante
where id_materia in (
   select id_materia
   from materia
   where horario = '08:00-09:00'
);

-- 4: Nombre de las materias que son impartidas en más de un grupo.
create view vista_materias_multiples_grupos as
select nombre
from materia
where id_materia in (
   select id_materia
   from materia
   group by id_materia
   having count(id_grupo) >= 1
);

-- 5: Nombre de las personas que no estan estudiando "filosofia".
create view vista_estudiantes_no_filosofia as
select nombre
from estudiante
where id_materia not in (
   select id_materia
   from materia
   where nombre="Filosofía"
);

-- Para ver las vistas al final.



-- 1: Nombre de los maestros con 5 años de experiencia en "Matemáticas Aplicadas"
SELECT * FROM vista_maestros_experiencia_matematicas;

-- 2: Nombre de las materias que tienen asignado un maestro con especialidad en "Ciberseguridad"
SELECT * FROM vista_materias_maestros_ciberseguridad;

-- 3: Nombre de los estudiantes que cursan materias en el horario de "08:00-09:00"
SELECT * FROM vista_estudiantes_horario;

-- 4: Nombre de las materias que son impartidas en más de un grupo
SELECT * FROM vista_materias_multiples_grupos;

-- 5: Nombre de las personas que no están estudiando "Filosofía"
SELECT * FROM vista_estudiantes_no_filosofia;
-----------------------------------------
-- JUEGO
USE juego;
-- 1: Nombres de los jugadores que tienen un nivel mayor que el nivel del jugador con ID 5.
create view vista_jugadores_mayor_nivel as
select nombre
from jugador
where nivel > (
   select nivel
   from jugador
   where id_jugador = 5
);

-- 2: Objetos que tienen una cantidad mayor que la media de objetos en inventario.
create view vista_objetos_mayor_cantidad as
select nombre
from objetos
where id_objeto in (
   select id_objeto
   from inventario
   where cantidad > (
      select avg(cantidad)
      from inventario
   )
);

-- 3: Enemigos que pertenecen a un nivel con dificultad "Dificil".
create view vista_enemigos_dificil as
select nombre
from enemigos
where id_nivel in (
   select id_nivel
   from niveles
   where dificultad = 'Difícil'
);

-- 4: Obtener los niveles que tienen mas de 5 enemigos.
create view vista_niveles_mas_enemigos as
select descripcion
from niveles
where id_nivel in (
   select id_nivel
   from enemigos
   group by id_nivel
   having count(id_enemigo) > 5
);

-- 5: Jugadores que tienen al menos una habilidad que aumenta su fuerza.
create view vista_jugadores_habilidad_fuerza as
select nombre
from jugador
where id_jugador in (
   select id_jugador
   from habilidades
   where descripcion like '%fuerza%'
);

-- Para ver las vistas al final.

-- 1: Nombres de los jugadores que tienen un nivel mayor que el nivel del jugador con ID 5
SELECT * FROM vista_jugadores_mayor_nivel;

-- 2: Objetos que tienen una cantidad mayor que la media de objetos en inventario
SELECT * FROM vista_objetos_mayor_cantidad;

-- 3: Enemigos que pertenecen a un nivel con dificultad "Difícil"
SELECT * FROM vista_enemigos_dificil;

-- 4: Obtener los niveles que tienen más de 5 enemigos
SELECT * FROM vista_niveles_mas_enemigos;

-- 5: Jugadores que tienen al menos una habilidad que aumenta su fuerza
SELECT * FROM vista_jugadores_habilidad_fuerza;
