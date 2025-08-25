USE productos_prueba;
-- Actualizar el precio del producto "Silla" a 130.00.
update productos
set precio=130.00
where nombre="silla";
-- Incrementar en un 10% el precio de todos los productos de la categoría "Tecnología".
update productos
set precio=precio * 1.10
where categoria="Tecnología";
-- Aumentar el stock de todos los productos con stock menor o igual a 10 en 5 unidades.
update productos
set stock=stock+5
where stock<=10;
-- Cambiar el nombre del producto con id = 6 a "Escritorio de Madera".
update productos
set categoria="Escritorio de Madera"
where id=6;
-- Reducir en un 5% el precio de los productos cuyo precio sea mayor a 500.
update productos
set precio=precio*0.95
where precio>500;
-- Actualizar la categoría del producto "Monitor" a "Electrónica".
update productos 
set categoria="Electrónica"
where nombre="Monitor";
-- Establecer el stock en 0 para todos los productos con un precio inferior a 30.
update productos
set stock=0
where precio<30;
-- Eliminar el producto con el nombre "Mouse".
delete from productos
where nombre="Mouse";

-- Eliminar todos los productos cuya categoría sea "Muebles" y cuyo stock sea menor a 10.
delete from productos
where categoria="Muebles" and stock<10;
-- Eliminar los productos cuyo precio sea mayor a 1000.
delete from productos
where precio>1000;
-- Eliminar el producto con id igual a 4.
delete from productos
where id=4;
-- Eliminar todos los productos que tengan un stock igual a 0.
delete from productos
where stock=0;
-- Actualiza el precio de todos los productos de la categoría "Tecnología" en un 15%, pero solo si su precio actual es menor a 1000.
update productos
set precio = precio * 1.15
where categoria = 'Tecnología' and precio < 1000;
-- Elimina todos los productos cuyo stock sea menor al promedio del stock de todos los productos.
delete from productos
where stock < (select avg(stock) from productos);
-- Cambia el nombre de todos los productos de la categoría "Muebles"agregando la palabra "Deluxe" al final del nombre.
update productos
set nombre=concat(nombre, ' Deluxe')
where categoria = 'Muebles';


-------------------------------------------------------------------------------------------------------------------------------------------
CREATE SCHEMA `productos_prueba`;
USE productos_prueba;
CREATE TABLE productos (
 id INT PRIMARY KEY,
 nombre VARCHAR(50),
 categoria VARCHAR(50),
 precio DECIMAL(10, 2),
 stock INT
);
INSERT INTO productos (id, nombre, categoria, precio, stock) VALUES
(1, 'Laptop', 'Tecnología', 1500.00, 10),
(2, 'Mouse', 'Tecnología', 25.00, 100),
(3, 'Teclado', 'Tecnología', 50.00, 60),
(4, 'Monitor', 'Tecnología', 300.00, 20),
(5, 'Silla', 'Muebles', 120.00, 15),
(6, 'Escritorio', 'Muebles', 250.00, 5),
(7, 'Tablet', 'Tecnología', 850.00, 23),
(8, 'Auriculares', 'Tecnología', 120.00, 47),
(9, 'Impresora', 'Tecnología', 300.00, 18),
(10, 'Disco Duro Externo', 'Tecnología', 220.00, 33),
(11, 'Smartwatch', 'Tecnología', 400.00, 39),
(12, 'Cámara Digital', 'Tecnología', 750.00, 12),
(13, 'Proyector', 'Tecnología', 600.00, 9),
(14, 'Router WiFi', 'Tecnología', 95.00, 58),
(15, 'Soporte para Laptop', 'Tecnología', 50.00, 76),
(16, 'Cargador Universal', 'Tecnología', 35.00, 97),
(17, 'Estantería', 'Muebles', 450.00, 7),
(18, 'Mesa de Centro', 'Muebles', 220.00, 10),
(19, 'Lámpara de Pie', 'Muebles', 150.00, 17),
(20, 'Cama', 'Muebles', 900.00, 3),
(21, 'Armario', 'Muebles', 750.00, 5),
(22, 'Banco Alto', 'Muebles', 100.00, 13),
(23, 'Taburete', 'Muebles', 70.00, 21),
(24, 'Sofá', 'Muebles', 200.00,2),
(25, 'Cojín', 'Muebles', 45.00, 48),
(26, 'Perchero', 'Muebles', 85.00, 19);
