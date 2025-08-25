use sakila;
-- Liste los identificadores, títulos y descripciones de las películas en el catalogo 
select film.film_id,film.title,film.description,inventory.film_id
from film 
inner join inventory on film.film_id = inventory.film_id;
/*Liste los identificadores, títulos de las películas en el catalogo y nombres completos
de los actores que participan en cada una de ellas*/ 
select f.film_id, f.title, concat(a.first_name," ", a.last_name) as actor_name
from film f
join film_actor fa on f.film_id = fa.film_id
join actor a on fa.actor_id = a.actor_id;
/*Liste los nombres completos de los actores registrados asi como los títulos
de las películas en que participan que están el catalogo de la empresa*/ 
select concat(a.first_name," ", a.last_name) as actor_name, f.title
from actor a
join film_actor fa on a.actor_id = fa.actor_id
join film f on fa.film_id = f.film_id;
-- Liste los nombres de los clientes y los títulos de las películas que ha rentado
select concat(c.first_name," ", c.last_name) as customer_name, f.title
from customer c
join rental r on c.customer_id = r.customer_id
join inventory i on r.inventory_id = i.inventory_id
join film f on i.film_id = f.film_id;
-- Lista cuantos clientes tiene cada miembro del staff 
select s.staff_id, concat(s.first_name," ", s.last_name) as staff_name, COUNT(c.customer_id) as customer_count
from staff s
join store st on s.staff_id = st.manager_staff_id
join customer c on st.store_id = c.store_id
group by s.staff_id, s.first_name, s.last_name;
-- Calcularemos la suma de pagos registrados agrupados por tienda y la dirección de la tienda 
select st.store_id, ad.address, SUM(p.amount) as total_payments
from store st
join address ad on st.address_id = ad.address_id
join staff sf on st.store_id = sf.store_id
join payment p on sf.staff_id = p.staff_id
group by st.store_id, ad.address;
