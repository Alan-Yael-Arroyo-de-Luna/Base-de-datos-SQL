use sakila;
/*Resuelve las siguientes consultas, utilizando Subqueries para ello,
guarda el código y capturas de los queries funcionando en PDF y 
adjuntarlo con el mismo formato que las anteriores:*/

-- Muestra los títulos de las películas que tienen la misma duración que la película 'ALIEN CENTER'.
select title
from film 
where length=(
 select length
 from film
 where title='ALIEN CENTER'
);
-- Muestra los nombres de los clientes que han hecho al menos un pago mayor a 5 dólares. 
select concat(first_name," ",last_name)as Nombres
from customer 
where customer_id in(
 select customer_id
 from payment
 where amount>5
);
-- Muestra los títulos de las películas que tienen el mismo precio de renta que la película 'ZOOLANDER FICTION'.
select title 
from film 
where rental_rate=(
    select rental_rate 
    from film 
    where title='ZOOLANDER FICTION'
);

-- Muestra los nombres de los actores que actuaron en la película 'GHOSTBUSTERS ELF'.
select concat(first_name," ",last_name)as Nombres
from actor 
where actor_id=(
 select actor_id
 from film_actor
 where film_id=(
 select film_id
 from film
 where title='GHOSTBUSTERS ELF'
 )
);
-- Muestra las películas cuya duración es mayor al promedio de todas las películas.
select title
from film
where length>(
  select avg(length)
  from film
);
-- Lista los nombres de los clientes que han realizado al menos un pago. 
select concat(first_name," ",last_name)as Nombres
from customer 
where customer_id in(
 select distinct customer_id
 from payment
);
-- Muestra los títulos de las películas que nunca han sido rentadas. 
select title
from film
where film_id not in(
  select film_id
  from inventory
  where inventory_id in(
  select inventory_id
  from rental
  )
);
-- Muestra el nombre de las categorías que tienen más de 50 películas. 
select name
from category
where category_id in(
  select category_id
  from film_category
  group by category_id
  having count(film_id)>50
);
-- Muestra los nombres de los empleados que trabajan en la tienda que tiene más películas en inventario. 
select concat(first_name," ",last_name)as Nombres
from staff
where store_id=(
  select store_id
  from inventory
  group by store_id
  order by count(*)desc
  limit 1
  );
-- Muestra los títulos de las películas que tienen el mismo rating que la película 'ACADEMY DINOSAUR'. 
select title
from film
where rating=(
  select rating
  from film
  where title='ACADEMY DINOSAUR'
  );




-- Muestra el nombre de los actores que han participado en más de 20 películas. 
select concat(first_name," ",last_name)as Nombres
from actor
where actor_id in(
  select actor_id
  from film_actor
  group by actor_id
  having count(film_id)>20
  );
-- Muestra los títulos de las películas que tienen el mismo costo de reposición que la película 'CRUSADE HONEY'.
select title
from film
where replacement_cost=(
select replacement_cost
from film
where title='CRUSADE HONEY'
);
