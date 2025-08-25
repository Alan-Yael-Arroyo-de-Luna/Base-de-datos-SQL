use sakila;
/*Resuelve/elabora las siguientes consultas usando los JOINS vistos en clases anteriores, recuerda que puedes unir mas de una tabla para llegar a la solucion y utilizar mas de 1 tipo de JOIN para lograrlo,
En un PDF igual que las actividades anteriores poner el codigo de cada uno asi como la captura de pantalla de la consulta funcionando.*/

-- 1. Muestra los títulos de todas las películas junto con el nombre de la categoría a la que pertenecen.
select film.title, category.name 
from film
join film_category on film.film_id = film_category.film_id
join category on film_category.category_id = category.category_id;
-- 2. Lista todas las películas con el idioma en que están habladas. Si alguna película no tiene idioma, muestra "NULL".
select film.title, ifnull(language.name, 'NULL') as language_spoken
from film
left join language on film.language_id = language.language_id;

-- 3, Muestra todas las categorías, y si tienen películas, el número de películas en esa categoría. Si no tienen, muestra 0.
select category.name, count(film_category.film_id) as num_movies
from category
left join film_category on category.category_id = film_category.category_id
group by category.name;
-- 4. Lista todos los clientes y cuánto dinero han pagado en total. Si no han hecho pagos, muestra 0.
select customer.customer_id, customer.first_name, customer.last_name, ifnull(sum(payment.amount), 0) as total_paid
from customer
left join payment on customer.customer_id = payment.customer_id
group by customer.customer_id;
-- 5. Muestra todas las direcciones y, si hay una tienda en esa dirección, muestra su ID.
select address.address, ifnull(store.store_id, 'NULL') as store_id
from address
left join store on address.address_id = store.address_id;
-- 6. Muestra la fecha de renta y el título de la película que fue rentada.
select rental.rental_date, film.title
from rental
join inventory on rental.inventory_id = inventory.inventory_id
join film on inventory.film_id = film.film_id;
-- 7. Lista todos los empleados y la tienda en la que trabajan. Si algún empleado no tiene tienda asignada, muestra NULL.
select staff.staff_id, staff.first_name, staff.last_name, ifnull(store.store_id, 'NULL') as store_id
from staff
left join store on staff.store_id = store.store_id;
-- 8. Muestra todas las ciudades y la cantidad de clientes que viven en ellas. Si no hay clientes, muestra 0.
select city.city, count(customer.customer_id) as num_customers
from city
left join address on city.city_id = address.city_id
left join customer on address.address_id = customer.address_id
group by city.city;

-- 9. Lista los clientes junto con las películas que han rentado.
select customer.customer_id, customer.first_name, customer.last_name, film.title
from customer
join rental on customer.customer_id = rental.customer_id
join inventory on rental.inventory_id = inventory.inventory_id
join film on inventory.film_id = film.film_id;
-- 10. Muestra todas las películas y cuántas veces han sido rentadas. Incluye las que nunca se han rentado.
select film.title, count(rental.rental_id) as times_rented
from film
left join inventory on film.film_id = inventory.film_id
left join rental on inventory.inventory_id = rental.inventory_id
group by film.title;
-- 11. Muestra todos los actores junto con la cantidad de películas en las que han actuado. Si un actor no ha actuado en ninguna película, mostrar 0.
select actor.actor_id, actor.first_name, actor.last_name, count(film_actor.film_id) as num_movies
from actor
left join film_actor on actor.actor_id = film_actor.actor_id
group by actor.actor_id;
-- 12. Muestra todas las tiendas, incluso si no tienen empleados asignados, junto con la cantidad de empleados que trabajan en cada una.
select store.store_id, count(staff.staff_id) as num_employees
from store
left join staff on store.store_id = staff.store_id
group by store.store_id;
