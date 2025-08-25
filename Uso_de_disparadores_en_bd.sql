use sakila
-- A) Resuelve y elabora los siguientes disparadores en MySQL usando Sakila:
 
-- 1. Actualizar last_update de customer cuando se actualice su dirección
-- Crea un trigger que actualice el campo last_update de la tabla customer cuando se modifique su address_id.
DELIMITER //

CREATE TRIGGER trg_update_customer_last_update
BEFORE UPDATE ON customer
FOR EACH ROW
BEGIN
    IF OLD.address_id <> NEW.address_id THEN
        SET NEW.last_update = NOW();
    END IF;
END;
//

DELIMITER ;

-- UPDATE
UPDATE customer
SET address_id = 5
WHERE customer_id = 1;

-- SELECT
SELECT customer_id, address_id, last_update
FROM customer
WHERE customer_id = 1;


-- 2. Actualizar last_update de rental al insertar un payment
-- Cuando se inserte un pago, actualiza el campo last_update del rental asociado.
DELIMITER //

CREATE TRIGGER trg_update_rental_last_update_on_payment
AFTER INSERT ON payment
FOR EACH ROW
BEGIN
    UPDATE rental
    SET last_update = NOW()
    WHERE rental_id = NEW.rental_id;
END;
//

DELIMITER ;

-- INSERT
INSERT INTO payment (customer_id, staff_id, rental_id, amount, payment_date)
VALUES (1, 1, 1, 5.99, NOW());

-- SELECT
SELECT rental_id, last_update
FROM rental
WHERE rental_id = 1;

-- 3. Actualizar last_update de la tabla inventory al actualizar film_id
-- Cuando se actualice el film_id de un inventario, actualiza su campo last_update.
DELIMITER //

CREATE TRIGGER trg_update_inventory_last_update
BEFORE UPDATE ON inventory
FOR EACH ROW
BEGIN
    IF OLD.film_id <> NEW.film_id THEN
        SET NEW.last_update = NOW();
    END IF;
END;
//

DELIMITER ;

-- UPDATE
UPDATE inventory
SET film_id = 2
WHERE inventory_id = 1;

-- SELECT
SELECT inventory_id, film_id, last_update
FROM inventory
WHERE inventory_id = 1;

-- 4. Actualizar last_update de la tabla staff cuando se modifique su nombre
-- Cuando se actualice el first_name o last_name de un empleado (staff), también debe actualizarse el campo last_update.
DELIMITER //

CREATE TRIGGER trg_update_staff_last_update
BEFORE UPDATE ON staff
FOR EACH ROW
BEGIN
    IF OLD.first_name <> NEW.first_name OR OLD.last_name <> NEW.last_name THEN
        SET NEW.last_update = NOW();
    END IF;
END;
//

DELIMITER ;

-- UPDATE
UPDATE staff
SET first_name = 'John'
WHERE staff_id = 1;

-- SELECT
SELECT staff_id, first_name, last_name, last_update
FROM staff
WHERE staff_id = 1;
------------------------------------------------------------
-- TIENDA DEPARTAMENTAL.
USE tienda_departamental;

DELIMITER //

CREATE TRIGGER actualizar_existentes_ventas
AFTER INSERT ON ventas
FOR EACH ROW
BEGIN
  UPDATE Articulo
  SET existentes = existentes - NEW.cantidad_ventas
  WHERE id_articulo = NEW.id_articulo;
END;

//

DELIMITER ;

INSERT INTO ventas (id_cliente, id_articulo, cantidad_ventas, fecha_producto) 
VALUES (3, 5, 2, '2025-05-26');

SELECT id_articulo, existentes 
FROM Articulo 
WHERE id_articulo = 5;
----------------------------------------------
-- LIGA_FUTBOL
use liga_futbol;
DELIMITER //

CREATE TRIGGER actualiza_numero_jugadores
BEFORE INSERT ON jugador
FOR EACH ROW
BEGIN
    UPDATE equipo
    SET numero_jugadores = numero_jugadores + 1
    WHERE id_equipo = NEW.id_equipo;
END //

DELIMITER ;

UPDATE jugador 
SET nombre = 'Carlos P. Renovado' 
WHERE id_jugador = 10;

SELECT id_equipo, nombre, numero_jugadores 
FROM equipo 
WHERE id_equipo = 3;
------------------------------------------------
-- ESCUELA
use escuela;
DELIMITER $$

CREATE TRIGGER verificar_cambio_grupo
BEFORE UPDATE ON estudiante
FOR EACH ROW
BEGIN
    IF NEW.id_grupo != OLD.id_grupo THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'No está permitido cambiar de grupo directamente.';
    END IF;
END$$

DELIMITER ;

UPDATE estudiante 
SET id_grupo = 5 
WHERE id_estudiante = 15;

SELECT id_estudiante, nombre, id_grupo 
FROM estudiante 
WHERE id_estudiante = 15;
-----------------------------------------------
-- JUEGO
use juego;
DELIMITER $$

CREATE TRIGGER after_delete_inventario
AFTER DELETE ON inventario
FOR EACH ROW
BEGIN
    -- Borra todos los artículos relacionados con el inventario eliminado
    DELETE FROM articulos WHERE id_inventario = OLD.id_inventario;
END $$

DELIMITER ;

SELECT a.id_articulo, a.nombre, categoria
FROM articulos a
JOIN inventario i ON a.id_inventario = i.id_inventario;
