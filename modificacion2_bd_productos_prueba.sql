CREATE TABLE productos (
    id INT PRIMARY KEY,
    nombre VARCHAR(50),
    categoria VARCHAR(50),
    precio DECIMAL(10, 2),
    stock INT,
    stock_status VARCHAR(20)
);
INSERT INTO productos (id, nombre, categoria, precio, stock) VALUES
(1, 'Laptop', 'Tecnología', 1500.00, 10),
(2, 'Mouse', 'Tecnología', 25.00, 0),
(3, 'Teclado', 'Tecnología', 50.00, 60),
(4, 'Monitor', 'Tecnología', 300.00, 20),
(5, 'Silla', 'Muebles', 120.00, 15),
(6, 'Escritorio', 'Muebles', 250.00, 5);
----------------------------------------------------------------------------------------------
IFNULL
 CREATE TABLE productos (
    id INT PRIMARY KEY,
    nombre VARCHAR(50),
    categoria VARCHAR(50),
    precio DECIMAL(10, 2),
    stock INT,
    descuento DECIMAL(10, 2)
);
INSERT INTO productos (id, nombre, categoria, precio, stock, descuento) VALUES
(1, 'Laptop', 'Tecnología', 1500.00, 10, NULL),
(2, 'Mouse', 'Tecnología', 25.00, NULL, 5.00),
(3, 'Teclado', 'Tecnología', 50.00, 60, NULL),
(4, 'Monitor', 'Tecnología', 300.00, 20, 15.00),
(5, 'Silla', 'Muebles', 120.00, NULL, NULL),
(6, 'Escritorio', 'Muebles', 250.00, 5, 10.00);
---------------------------------------------------------------------------------------------------

use productos_prueba;
/*Actividad CASE
CREATE TABLE productos (
    id INT PRIMARY KEY,
    nombre VARCHAR(50),
    categoria VARCHAR(50),
    precio DECIMAL(10, 2),
    stock INT,
    stock_status VARCHAR(20)
);
INSERT INTO productos (id, nombre, categoria, precio, stock) VALUES
(1, 'Laptop', 'Tecnología', 1500.00, 10),
(2, 'Mouse', 'Tecnología', 25.00, 0),
(3, 'Teclado', 'Tecnología', 50.00, 60),
(4, 'Monitor', 'Tecnología', 300.00, 20),
(5, 'Silla', 'Muebles', 120.00, 15),
(6, 'Escritorio', 'Muebles', 250.00, 5);*/
SET SQL_SAFE_UPDATES = 0;

/*1. Mostrar el nombre y una columna llamada rango_precio que clasifique los productos así:
 
"Económico" si el precio es menor a 100.
"Moderado" si el precio está entre 100 y 500.
"Caro" si el precio es mayor a 500.*/
select nombre,
case
when precio < 100 then "Económico"
when precio between 100 and 500 then "Moderado"
else "Caro"
end as rango_precio
from productos;

/*2. Mostrar el nombre del producto y una columna disponibilidad que diga:
 
"Sin Stock" si el stock es 0.
"Bajo Stock" si el stock es menor a 20.
"Disponible" si el stock es igual o mayor a 20.*/
 select nombre,
 case 
 when stock=0 then "sin stock"
 when stock<20 then "bajo stock"
 else "disponible"
 end as disponibilidad
 from productos;
/*3. Agregar una columna calculada llamada descuento que aplique lo siguiente:
 
Si el precio es mayor a 1000, aplicar un descuento del 10%.
Si el precio es entre 500 y 1000, aplicar un descuento del 5%.
En otros casos, sin descuento (0).*/
select nombre, precio,
case
when precio > 1000 then precio * 0.10
when precio between 500 and 1000 then precio * 0.05
else 0
end as descuento
from productos;

/*4. Actualizar la columna stock_status de la tabla productos con los siguientes valores:

"Sin Stock" si el stock es 0.
"Bajo" si el stock es menor a 20.
"Disponible" si el stock es igual o mayor a 20.*/
update productos
set stock_status=case
when precio=0 then "sin stock"
when precio<20 then "bajo"
else "disponible"
end;
/*5. Actualizar la categoría de los productos:
 
Si el precio es mayor a 1000, cambiar la categoría a "Alta Gama".
Si el precio está entre 500 y 1000, cambiar a "Gama Media".
En otros casos, dejar la categoría como "Gama Baja".*/
update productos
set categoria=case
when precio>1000 then "alta gama"
when precio between 500 and 1000 then "gama media"
else "gama baja"
end;
 
/*6. Ordenar los productos mostrando primero los "Sin Stock", luego los de "Bajo Stock" 
 y al final los "Disponibles".*/
select * from productos
order by
case 
when stock=0 then 1 
when stock<10 then 2 
else 3 
end;
 /*7. Ordenar los productos por precio según la siguiente prioridad:
 
Primero los productos "Caros" (precio > 1000).
Luego los "Moderados" (precio entre 500 y 1000).
Por último, los "Económicos" (precio menor a 500).*/
select * from productos
order by
case 
when precio>1000 then 1 
when precio between 500 and 1000 then 2 
else 3 
end;
 /*8. Mostrar una lista de productos con una columna oferta_especial que indique:
 
"Sí" si el producto está en la categoría "Muebles" y tiene un stock menor a 10.
"No" en caso contrario.*/
select nombre,categoria,stock,
case 
when categoria="Muebles" and stock<10 then "si"
else"no"
end as oferta_especial
from productos;

----------------------------------------------------------
 USE productos_prueba_2;
/*IFNULL
 
CREATE TABLE productos (
    id INT PRIMARY KEY,
    nombre VARCHAR(50),
    categoria VARCHAR(50),
    precio DECIMAL(10, 2),
    stock INT,
    descuento DECIMAL(10, 2)
);
 
INSERT INTO productos (id, nombre, categoria, precio, stock, descuento) VALUES
(1, 'Laptop', 'Tecnología', 1500.00, 10, NULL),
(2, 'Mouse', 'Tecnología', 25.00, NULL, 5.00),
(3, 'Teclado', 'Tecnología', 50.00, 60, NULL),
(4, 'Monitor', 'Tecnología', 300.00, 20, 15.00),
(5, 'Silla', 'Muebles', 120.00, NULL, NULL),
(6, 'Escritorio', 'Muebles', 250.00, 5, 10.00);*/
 
-- Mostrar todos los productos y su stock. Si el stock es NULL, mostrar 0.
select *, ifnull(stock, 0) as stock_disponible from productos;
/* Mostrar el nombre del producto y el precio_final considerando el descuento. 
Si descuento es NULL, considerarlo como 0.*/
select nombre,precio, ifnull(descuento,0) as precio_final from productos;
-- Mostrar el nombre y una columna categoria_segura que muestre "Desconocida" si la categoría es NULL.
select nombre,ifnull(categoria,"desconocida")as categoria_segura from productos;
-- Actualizar el campo stock para que, si es NULL, se establezca en 0.
update productos set stock=ifnull(stock,0);
-- Actualizar el campo descuento para que, si es NULL, se establezca en 0.
update productos set descuento=ifnull(descuento,0);
-- Mostrar todos los productos ordenados por stock, considerando los NULL como 0.
select * from productos order by ifnull(stock,0);
