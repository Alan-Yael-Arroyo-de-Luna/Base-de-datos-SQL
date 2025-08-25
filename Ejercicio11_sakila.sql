use sakila;

-- Crea un procedimiento que reciba el customer_id y devuelva el nombre completo (first_name + last_name) como salida.
DELIMITER $$
create procedure nombres_completos(in customer_id int)
begin
    select concat(first_name, ' ', last_name) as nombre_completo
    from customer
    where customer.customer_id = customer_id;
end $$
DELIMITER ;
CALL nombres_completos(1);
-- Crear un procedimiento que reciba el nombre de una categoría (por ejemplo, 'Action') y devuelva cuántas películas hay en esa categoría.
DELIMITER $$
create procedure peliculas_categorias(in category_name varchar(100))
begin
    select count(film.film_id) as pelicula
    from film
    join film_category on film.film_id = film_category.film_id
    join category on film_category.category_id = category.category_id
    where category.name = category_name;
end $$
DELIMITER ;
CALL peliculas_categorias('Action');

-- Crea un procedimiento que reciba un customer_id y devuelva 1 si existe, o 0 si no.
DELIMITER $$
create procedure procedimiento_cliente(in customer_id int, out existente int)
begin
    select count(*) into existente
    from customer
    where customer.customer_id = customer_id;
end $$
DELIMITER ;
CALL procedimiento_cliente(1, @existente);
SELECT @existente;

-- Crear un procedimiento que reciba un número (min_duracion) y muestre todas las películas que duran más que ese valor.
DELIMITER $$
create procedure duracion_peliculas(in min_duracion int)
begin
    select title, length
    from film
    where length > min_duracion;
end $$
DELIMITER ;
CALL duracion_peliculas(100);

-- Crea un procedimiento que reciba el customer_id y devuelva una lista de títulos de películas que ha rentado.
DELIMITER $$
create procedure peliculas_rantadas(in customer_id int)
begin
    select distinct film.title
    from rental
    join inventory on rental.inventory_id = inventory.inventory_id
    join film on inventory.film_id = film.film_id
    where rental.customer_id = customer_id;
end $$
DELIMITER ;
CALL peliculas_rantadas(1);

-- Crear un procedimiento que reciba el store_id y devuelva el total de dinero generado por esa tienda.
DELIMITER $$
create procedure dinero_tienda(in store_id int)
begin
    select sum(payment.amount) as total_dinero
    from payment
    join rental on payment.rental_id = rental.rental_id
    join inventory on rental.inventory_id = inventory.inventory_id
    join store on inventory.store_id = store.store_id
    where store.store_id = store_id;
end $$
DELIMITER ;
CALL dinero_tienda(1);

-- Crear un procedimiento que reciba el film_id y devuelva el número de copias disponibles en la tabla inventory.
DELIMITER $$
create procedure numero_copias_disponibles(in film_id int)
begin
    select count(*) as available_copies
    from inventory
    where inventory.film_id = film_id;
end $$
DELIMITER ;
CALL numero_copias_disponibles(10);

-- Crear un procedimiento que reciba el film_id y muestre una lista con los nombres de los actores que participan en esa película.
 DELIMITER $$
create procedure actores_film(in film_id int)
begin
    select actor.first_name, actor.last_name
    from film_actor
    join actor on film_actor.actor_id = actor.actor_id
    where film_actor.film_id = film_id;
end $$
DELIMITER ;
CALL actores_film(5);

-- Recibir el customer_id y devolver el correo electrónico del cliente.
DELIMITER $$
create procedure cliente_email(in customer_id int)
begin
    select email
    from customer
    where customer.customer_id = customer_id;
end $$
DELIMITER ;
CALL cliente_email(1);

-- Recibir el nombre de una ciudad y devolver cuántos clientes viven ahí.
 DELIMITER $$
create procedure nombre_ciudad(in city_name varchar(255))
begin
    select count(customer.customer_id) as cliente_ciudad
    from customer
    join address on customer.address_id = address.address_id
    join city on address.city_id = city.city_id
    where city.city = city_name;
end $$
DELIMITER ;
CALL nombre_ciudad('Monterrey');

-- Recibir la clasificación (rating, como 'PG' o 'R') y mostrar las películas con esa clasificación.
DELIMITER $$
create procedure clasificacion_rating(in rating varchar(10))
begin
    select title
    from film
    where film.rating = rating;
end $$
DELIMITER ;
CALL clasificacion_rating('PG');
CALL clasificacion_rating('R');


-- Recibir el estado (activo o inactivo) y mostrar la lista de clientes.
DELIMITER $$
create procedure cliente_estado(in active_status tinyint)
begin
    select customer_id, first_name, last_name
    from customer
    where customer.active = active_status;
end $$
DELIMITER ;
CALL cliente_estado(1);

-- Recibir un número y mostrar las películas con duración menor a ese valor.
DELIMITER $$
create procedure pelicula_duracion_max(in max_duration int)
begin
    select title, length
    from film
    where length < max_duration;
end $$
DELIMITER ;
CALL  pelicula_duracion_max(100);

-- Recibir una fecha y listar los clientes registrados después de esa fecha.
DELIMITER $$
create procedure cliente_registro(in registration_date date)
begin
    select customer_id, first_name, last_name, create_date
    from customer
    where create_date > registration_date;
end $$
DELIMITER ;
CALL cliente_registro('2006-01-01');

-- Recibir un store_id y mostrar todas las películas disponibles en esa tienda.
DELIMITER $$
create procedure pelicula_disponible(in store_id int)
begin
    select distinct film.title
    from inventory
    join film on inventory.film_id = film.film_id
    where inventory.store_id = store_id;
end $$
DELIMITER ;
CALL pelicula_disponible(1);
-----------------------------------------------------------
use sakila; 

-- Crea un procedimiento que reciba el customer_id y devuelva el nombre completo (first_name + last_name) como salida.
DELIMITER $$
create procedure nombres_completos(in customer_id int)
begin
    select concat(first_name, ' ', last_name) as nombre_completo
    from customer
    where customer.customer_id = customer_id;
end $$
DELIMITER ;
CALL nombres_completos(1);
-- Crear un procedimiento que reciba el nombre de una categoría (por ejemplo, 'Action') y devuelva cuántas películas hay en esa categoría.
DELIMITER $$
CREATE PROCEDURE cate_peliculas(IN category_name VARCHAR(100))
BEGIN
    SELECT COUNT(film.film_id) AS pelicula
    FROM film
    JOIN film_category ON film.film_id = film_category.film_id
    JOIN category ON film_category.category_id = category.category_id
    WHERE category.name COLLATE utf8mb4_general_ci = category_name COLLATE utf8mb4_general_ci;
END $$
DELIMITER ;


CALL cate_peliculas('Action');

-- Crea un procedimiento que reciba un customer_id y devuelva 1 si existe, o 0 si no.
DELIMITER $$
create procedure procedimiento_cliente(in customer_id int, out existente int)
begin
    select count(*) into existente
    from customer
    where customer.customer_id = customer_id;
end $$
DELIMITER ;
CALL procedimiento_cliente(1, @existente);
SELECT @existente;

-- Crear un procedimiento que reciba un número (min_duracion) y muestre todas las películas que duran más que ese valor.
DELIMITER $$
create procedure duracion_peliculas(in min_duracion int)
begin
    select title, length
    from film
    where length > min_duracion;
end $$
DELIMITER ;
CALL duracion_peliculas(100);

-- Crea un procedimiento que reciba el customer_id y devuelva una lista de títulos de películas que ha rentado.
DELIMITER $$
create procedure peliculas_rantadas(in customer_id int)
begin
    select distinct film.title
    from rental
    join inventory on rental.inventory_id = inventory.inventory_id
    join film on inventory.film_id = film.film_id
    where rental.customer_id = customer_id;
end $$
DELIMITER ;
CALL peliculas_rantadas(1);

-- Crear un procedimiento que reciba el store_id y devuelva el total de dinero generado por esa tienda.
DELIMITER $$
create procedure dinero_tienda(in store_id int)
begin
    select sum(payment.amount) as total_dinero
    from payment
    join rental on payment.rental_id = rental.rental_id
    join inventory on rental.inventory_id = inventory.inventory_id
    join store on inventory.store_id = store.store_id
    where store.store_id = store_id;
end $$
DELIMITER ;
CALL dinero_tienda(1);

-- Crear un procedimiento que reciba el film_id y devuelva el número de copias disponibles en la tabla inventory.
DELIMITER $$
create procedure numero_copias_disponibles(in film_id int)
begin
    select count(*) as available_copies
    from inventory
    where inventory.film_id = film_id;
end $$
DELIMITER ;
CALL numero_copias_disponibles(10);

-- Crear un procedimiento que reciba el film_id y muestre una lista con los nombres de los actores que participan en esa película.
 DELIMITER $$
create procedure actores_film(in film_id int)
begin
    select actor.first_name, actor.last_name
    from film_actor
    join actor on film_actor.actor_id = actor.actor_id
    where film_actor.film_id = film_id;
end $$
DELIMITER ;
CALL actores_film(5);

-- Recibir el customer_id y devolver el correo electrónico del cliente.
DELIMITER $$
create procedure cliente_email(in customer_id int)
begin
    select email
    from customer
    where customer.customer_id = customer_id;
end $$
DELIMITER ;
CALL cliente_email(1);

-- Recibir el nombre de una ciudad y devolver cuántos clientes viven ahí.
DELIMITER $$
CREATE PROCEDURE nombres_ciudad(IN city_name VARCHAR(255))
BEGIN
    SELECT COUNT(customer.customer_id) AS cliente_ciudad
    FROM customer
    JOIN address ON customer.address_id = address.address_id
    JOIN city ON address.city_id = city.city_id
    WHERE city.city COLLATE utf8mb4_general_ci = city_name COLLATE utf8mb4_general_ci;
END $$
DELIMITER ;
CALL nombres_ciudad('Monterrey');

-- Recibir la clasificación (rating, como 'PG' o 'R') y mostrar las películas con esa clasificación.
DELIMITER $$
create procedure obtener_peliculas_por_ratings(in clasificacion varchar(10))
begin
    select title, rating
    from film
    where rating = clasificacion;
end $$
DELIMITER ;
call obtener_peliculas_por_ratings('PG');
set @clasificacion := 'PG';

prepare stmt from
'select title, rating from film where rating = ?';

execute stmt using @clasificacion;

deallocate prepare stmt;


-- Recibir el estado (activo o inactivo) y mostrar la lista de clientes.
DELIMITER $$
create procedure cliente_estado(in active_status tinyint)
begin
    select customer_id, first_name, last_name
    from customer
    where customer.active = active_status;
end $$
DELIMITER ;
CALL cliente_estado(1);

-- Recibir un número y mostrar las películas con duración menor a ese valor.
DELIMITER $$
create procedure pelicula_duracion_max(in max_duration int)
begin
    select title, length
    from film
    where length < max_duration;
end $$
DELIMITER ;
CALL  pelicula_duracion_max(100);

-- Recibir una fecha y listar los clientes registrados después de esa fecha.
DELIMITER $$
create procedure cliente_registro(in registration_date date)
begin
    select customer_id, first_name, last_name, create_date
    from customer
    where create_date > registration_date;
end $$
DELIMITER ;
CALL cliente_registro('2006-01-01');

-- Recibir un store_id y mostrar todas las películas disponibles en esa tienda.
DELIMITER $$
create procedure pelicula_disponible(in store_id int)
begin
    select distinct film.title
    from inventory
    join film on inventory.film_id = film.film_id
    where inventory.store_id = store_id;
end $$
DELIMITER ;
CALL pelicula_disponible(1);
