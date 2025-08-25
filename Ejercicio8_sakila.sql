use sakila;
/*• Liste las ciudades (id y nombre) y las tiendas que se encuentran en cada ciudad, 
use RIGHT JOIN para mostrar TODAS las ciudades haya o no tiendas en ellas.*/ 
select city.city_id, city.city, store.store_id
from store
right join address on store.address_id = address.address_id
right join city on address.city_id = city.city_id;

/*• Liste los países (id y nombre) y las ciudades que se encuentran en cada país, 
use RIGHT JOIN para mostrar TODOS los países haya o no ciudades en ellos*/ 
select country.country_id, country.country, city.city_id, city.city
from city
right join country on city.country_id = country.country_id;
/*• Liste las ciudades (id y nombre) y los clientes que se encuentran en cada ciudad, 
use RIGHT JOIN para mostrar TODAS las ciudades haya o no clientes en ellas.*/
select city.city_id, city.city, customer.customer_id
from customer
right join address on customer.address_id = address.address_id
right join city on address.city_id = city.city_id;

-- • Liste las películas que para la tienda 1 no hayan sido rentadas 
select film.film_id, film.title
from film
join inventory on film.film_id = inventory.film_id
left join rental on inventory.inventory_id = rental.inventory_id
where inventory.store_id = 1 and rental.rental_id is null;

-- • Liste los nombres de los actores y en cuantas películas del catalogo participa 
select actor.first_name, actor.last_name, count(film_actor.film_id) as total_peliculas
from actor
left join film_actor on actor.actor_id = film_actor.actor_id
group by actor.actor_id;

-- • Liste los nombres de las películas y en cuantas tiendas están registradas 
select film.title, COUNT(distinct inventory.store_id) as tiendas
from film
left join inventory on film.film_id = inventory.film_id
group by film.film_id;

-- • Liste los idiomas y cuantas películas están habladas en ese idioma 
select language.name, count(film.film_id) as total_peliculas
from language
left join film on language.language_id = film.language_id
group by language.language_id;

-- • Liste cuantas veces ha sido rentada cada película en el catalogo 
select film.title, count(rental.rental_id) as total_rentas
from film
left join inventory on film.film_id = inventory.film_id
left join rental on inventory.inventory_id = rental.inventory_id
group by film.film_id;

-- • Liste cuantos pagos se realizaron en cada renta 
select rental.rental_id, count(payment.payment_id) as total_pagos
from rental
left join payment on rental.rental_id = payment.rental_id
group by rental.rental_id;

-- • Liste cuantas películas ha rentado cada cliente 
select customer.customer_id, customer.first_name, customer.last_name, count(rental.rental_id) as total_rentas
from customer
left join rental on customer.customer_id = rental.customer_id
group by customer.customer_id;

-- • Liste cuantas películas ha rentado cada miembro del staff 
select staff.staff_id, staff.first_name, staff.last_name, count(rental.rental_id) as total_rentas
from staff
left join rental on staff.staff_id = rental.staff_id
group by staff.staff_id;

-- • Liste los clientes que han generado pagos con un monto total mayor a $10 
select customer.customer_id, customer.first_name, customer.last_name, sum(payment.amount) as total_pagado
from customer
left join payment on customer.customer_id = payment.customer_id
group by customer.customer_id
having sum(payment.amount) > 10;

-- • Liste los empleados que han generado pagos con un monto total mayor a $100 
select staff.staff_id, staff.first_name, staff.last_name, sum(payment.amount) as total_pagado
from staff
left join payment on staff.staff_id = payment.staff_id
group by staff.staff_id
having sum(payment.amount) > 100;

-- • Calcule el número de pagos realizados por cada cliente en el mes de junio 
select customer.customer_id, count(payment.payment_id) as pagos_junio
from customer
left join payment on customer.customer_id = payment.customer_id
where month(payment.payment_date) = 6
group by customer.customer_id;

-- • Calcule la cantidad de películas por cada duración de renta (rental_duration) 
SELECT film.rental_duration, COUNT(film.film_id) AS total_peliculas
FROM film
LEFT JOIN inventory ON film.film_id = inventory.film_id
GROUP BY film.rental_duration;


-- • Calcule la cantidad total de pagos recibidos cada año 
select year(payment.payment_date) as año, sum(payment.amount) as total_pagado
from payment
right join customer on payment.customer_id = customer.customer_id
group by year(payment.payment_date);

-- • Calcule el monto total de pagos por cada día de la semana 
select dayname(payment.payment_date) as dia, sum(payment.amount) as total_pagado
from customer
left join payment on customer.customer_id = payment.customer_id
group by dia;


-- • Liste los días donde el total de pagos fue mayor a $50
select date(payment.payment_date) as fecha, sum(payment.amount) as total
from customer
left join payment on customer.customer_id = payment.customer_id
group by fecha
having total > 50;
 
-- • Calcule cuántas películas hay en cada duración (length) específica
select film.length, count(film.film_id) as total
from inventory
right join film on inventory.film_id = film.film_id
group by film.length;
 
-- • Calcule la cantidad de pagos realizados en cada tienda
select store.store_id, count(payment.payment_id) as total_pagos
from store
left join staff on store.store_id = staff.store_id
left join payment on staff.staff_id = payment.staff_id
group by store.store_id;

-- • Calcule el monto total de pagos por cada cliente, pero solo para aquellos que han realizado más de 5 pagos 
select customer.customer_id, count(payment.payment_id) as num_pagos, sum(payment.amount) as total_pagado
from customer
left join payment on customer.customer_id = payment.customer_id
group by customer.customer_id
having count(payment.payment_id) > 5;

-- • Calcule el número de películas (puede haber mas de 1 película por cada titulo) según su clasificación (rating) 
select film.rating, count(film.film_id)as total
from inventory
right join film on inventory.film_id = film.film_id
group by film.rating;

-- • Liste los clientes que han realizado pagos con un monto promedio mayor a $5 
select customer.customer_id, avg(payment.amount) as promedio_pago
from customer
left join payment on customer.customer_id = payment.customer_id
group by customer.customer_id
having promedio_pago > 5;

-- • Calcule la cantidad de títulos de películas en cada duración de renta (rental_duration) mayor a 5 días 
select film.rental_duration, count(distinct film.title) as total_titulos
from film
left join inventory on film.film_id = inventory.film_id
where film.rental_duration > 5
group by film.rental_duration;

-- • Liste el total de pagos recibidos por cada mes, pero solo los meses con más de 100 pagos 
select month(payment.payment_date) as mes, count(payment.payment_id) as total_pagos
from customer
left join payment on customer.customer_id = payment.customer_id
group by mes
having total_pagos > 100;

-- • Liste las clasificaciones de películas (rating) que tienen más de 50 películas registradas
select film.rating, count(film.film_id)as total
from film
left join inventory on film.film_id = inventory.film_id
group by film.rating
having total > 50;
