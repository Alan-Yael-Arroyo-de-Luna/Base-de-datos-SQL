--Tienda departamental:
/* CONSULTAS DE LA BASE DE DATOS DE LA TIENDA_DEPARTAMENTAL*/
USE Tienda_departamental;
-- 3 DISTINC
-- 1. Mostrar nombres de clientes únicos
SELECT DISTINCT nombre FROM cliente;


-- 2. Marcas únicas en los artículos
SELECT DISTINCT id_marca FROM Articulo;


-- 3. Números de teléfono únicos de proveedores
SELECT DISTINCT telefono FROM proveedor;


-- 3 LIMIT
-- 1. Mostrar los primeros 3 clientes
SELECT * FROM cliente LIMIT 3;


-- 2. Mostrar las primeras 5 marcas
SELECT * FROM Marca LIMIT 5;


-- 3. Mostrar las primeras 2 ventas
SELECT * FROM ventas LIMIT 2;


-- 3 ODER BY
-- 1. Ordenar clientes por nombre ascendente
SELECT * FROM cliente ORDER BY nombre ASC;


-- 2. Ordenar artículos por precio descendente
SELECT * FROM Articulo ORDER BY precio DESC;


-- 3. Ordenar proveedores por empresa alfabéticamente
SELECT * FROM proveedor ORDER BY nombre_empresa;


-- 3 Operadores de comparación(3, los que sean)
-- 1. Artículos con precio mayor a 100
SELECT * FROM Articulo WHERE precio > 100;


-- 2. Clientes con ID menor o igual a 5
SELECT * FROM cliente WHERE id_cliente <= 5;


-- 3. Ventas con cantidad igual a 10
SELECT * FROM ventas WHERE cantidad_ventas = 10;


-- 3 LIKE
-- 1. Clientes cuyo nombre empieza con 'A'
SELECT * FROM cliente WHERE nombre LIKE 'A%';
-- 2. Proveedores con empresa que contiene 'Tech'
SELECT * FROM proveedor WHERE nombre_empresa LIKE '%NVIDIA%';
-- 3. Artículos con nombre que termina en 'o'
SELECT * FROM Articulo WHERE nombre LIKE '%o';


-- 3 BETWEEN
-- 1. Artículos con precio entre 50 y 150
SELECT * FROM Articulo WHERE precio BETWEEN 50 AND 150;


-- 2. Ventas entre dos fechas
SELECT * FROM ventas WHERE fecha_producto BETWEEN '2025-01-01' AND '2025-03-31';


-- 3. Compras entre 5 y 10 unidades
SELECT * FROM Compras WHERE num_compras BETWEEN 5 AND 10;


-- 3 AND
-- 1. Artículos con precio mayor a 50 y existencia menor a 100
SELECT * FROM Articulo WHERE precio > 50 AND existentes < 100;


-- 2. Proveedores con teléfono y empresa definida
SELECT * FROM proveedor WHERE telefono IS NOT NULL AND nombre_empresa IS NOT NULL;


-- 3. Ventas con cantidad > 5 y fecha específica
SELECT * FROM ventas WHERE cantidad_ventas > 5 AND fecha_producto = '2025-03-25';


-- 3 OR
-- 1. Clientes con nombre 'Juan' o 'Ana'
SELECT * FROM cliente WHERE nombre = 'Juan' OR nombre = 'Ana';


-- 2. Artículos con precio menor a 50 o mayor a 500
SELECT * FROM Articulo WHERE precio < 50 OR precio > 500;


-- 3. Ventas con cantidad igual a 10 o 20
SELECT * FROM ventas WHERE cantidad_ventas = 10 OR cantidad_ventas = 20;


-- 3 NOT
-- 1. Artículos que no sean de la marca 1
SELECT * FROM Articulo WHERE id_marca NOT IN (1);


-- 2. Clientes sin dirección
SELECT * FROM cliente WHERE direccion NOT LIKE '%';


-- 3. Ventas que no tengan cantidad menor a 5
SELECT * FROM ventas WHERE NOT cantidad_ventas < 5;


-- 3 IN
-- 1. Ventas de artículos específicos
SELECT * FROM ventas WHERE id_articulo IN (1, 3, 5);


-- 2. Proveedores con ID 1, 2 o 4
SELECT * FROM proveedor WHERE id_proveedor IN (1, 2, 4);


-- 3. Clientes con ID 2, 4 o 6
SELECT * FROM cliente WHERE id_cliente IN (2, 4, 6);


-- 3 Operaciones matemáticas(las que sean, 3)
-- 1. Precio con 10% de descuento
SELECT nombre, precio * 0.9 AS precio_descuento FROM Articulo;


-- 2. Precio total (precio * cantidad) en ventas
SELECT id_venta, cantidad_ventas * precio AS total FROM ventas 
JOIN Articulo ON ventas.id_articulo = Articulo.id_articulo;


-- 3. Existencia después de vender 5 unidades
SELECT id_articulo, existentes - 5 AS nuevas_existencias FROM Articulo;


-- 3 MIN
-- 1. Precio mínimo de artículos
SELECT MIN(precio) AS precio_minimo FROM Articulo;


-- 2. Mínimo de existencias
SELECT MIN(existentes) AS min_existencias FROM Articulo;


-- 3. Fecha más antigua de compra
SELECT MIN(fecha_compra) AS primera_compra FROM Compras;


-- 3 MAX
-- 1. Precio máximo
SELECT MAX(precio) AS precio_maximo FROM Articulo;


-- 2. Mayor cantidad de ventas
SELECT MAX(cantidad_ventas) AS max_ventas FROM ventas;


-- 3. Última fecha de compra
SELECT MAX(fecha_compra) AS ultima_compra FROM Compras;


-- 3 COUNT
-- 1. Número de clientes
SELECT COUNT(*) AS total_clientes FROM cliente;


-- 2. Número de artículos
SELECT COUNT(*) AS total_articulos FROM Articulo;


-- 3. Número de ventas por cliente
SELECT id_cliente, COUNT(*) AS total_ventas FROM ventas GROUP BY id_cliente;


-- 3 SUM
-- 1. Suma de existencias
SELECT SUM(existentes) AS total_existencias FROM Articulo;


-- 2. Suma de cantidad de ventas
SELECT SUM(cantidad_ventas) AS total_ventas FROM ventas;


-- 3. Suma de compras por artículo
SELECT id_articulo, SUM(num_compras) AS total_compras 
FROM Compras GROUP BY id_articulo;


-- 3 AVG
-- 1. Precio promedio
SELECT AVG(precio) AS precio_promedio FROM Articulo;


-- 2. Promedio de existencias
SELECT AVG(existentes) AS promedio_existencias FROM Articulo;


-- 3. Promedio de cantidad de ventas
SELECT AVG(cantidad_ventas) AS promedio_ventas FROM ventas;


-- 3 CONCAT
-- 1. Nombre y teléfono de cliente juntos
SELECT CONCAT(nombre, ' - ', telefono) AS cliente_contacto FROM cliente;


-- 2. Marca y descripción unidas
SELECT CONCAT(nombre_marca, ': ', descripcion) AS marca_info FROM Marca;


-- 3. Vendedor con RFC completo
SELECT CONCAT(nombre, ' - ', rfc) AS vendedor_info FROM Vendedor;


-- 3 UPPER
-- 1. Nombres de clientes en mayúsculas
SELECT UPPER(nombre) AS nombre_mayus FROM cliente;


-- 2. Marcas en mayúsculas
SELECT UPPER(nombre_marca) AS marca_mayus FROM Marca;


-- 3. Empresas de proveedores en mayúsculas
SELECT UPPER(nombre_empresa) AS empresa_mayus FROM proveedor;


-- 3 LOWER
-- 1. Nombres de clientes en minúsculas
SELECT LOWER(nombre) AS nombre_minus FROM cliente;


-- 2. Marcas en minúsculas
SELECT LOWER(nombre_marca) AS marca_minus FROM Marca;


-- 3. Empresas de proveedores en minúsculas
SELECT LOWER(nombre_empresa) AS empresa_minus FROM proveedor;


-- 3 OFFSET
-- 1. Saltar los primeros 3 clientes
SELECT * FROM cliente LIMIT 5 OFFSET 3;


-- 2. Saltar las primeras 2 marcas
SELECT * FROM Marca LIMIT 5 OFFSET 2;


-- 3. Saltar las primeras 4 ventas
SELECT * FROM ventas LIMIT 5 OFFSET 4;


-- 3 GROUP BY y 3 HAVING
-- 1. Total de ventas por cliente con mínimo 2 ventas
SELECT id_cliente, COUNT(*) AS total_ventas FROM ventas
GROUP BY id_cliente HAVING total_ventas >= 2;


-- 2. Suma de existencias por marca con más de 50 productos
SELECT id_marca, SUM(existentes) AS total_existentes 
FROM Articulo GROUP BY id_marca HAVING total_existentes > 50;


-- 3. Ventas agrupadas por fecha con mínimo 3 registros
SELECT fecha_producto, COUNT(*) AS total FROM ventas
GROUP BY fecha_producto HAVING total >= 3;


-- 3 CASE
-- 1. Mostrar si un artículo es caro o barato (umbral: $100)
SELECT nombre, 
CASE 
WHEN precio > 100 THEN 'Caro'
ELSE 'Barato'
END AS categoria
FROM Articulo;


-- 2. Clasificar las ventas según cantidad
SELECT id_venta, cantidad_ventas,
CASE
WHEN cantidad_ventas >= 10 THEN 'Venta grande'
WHEN cantidad_ventas >= 5 THEN 'Venta mediana'
ELSE 'Venta pequeña'
END AS tipo_venta
FROM ventas;


-- 3. Categorizar clientes por ID
SELECT id_cliente, nombre,
CASE
WHEN id_cliente BETWEEN 1 AND 5 THEN 'Grupo 1'
WHEN id_cliente BETWEEN 6 AND 10 THEN 'Grupo 2'
ELSE 'Otros'
END AS grupo
FROM cliente;


-- 3 IFFNULL
-- 1. Mostrar teléfono del cliente o 'Sin teléfono' si es NULL
SELECT nombre, IFNULL(telefono, 'Sin teléfono') AS telefono_contacto
FROM cliente;


-- 2. Mostrar dirección del proveedor o 'Desconocida' si es NULL
SELECT nombre_empresa, IFNULL(direccion, 'Desconocida') AS direccion_proveedor
FROM proveedor;


-- 3. Mostrar descripción del departamento o 'Sin descripción' si es NULL
SELECT clave_departamental, IFNULL(descripcion, 'Sin descripción') AS detalle
FROM Departamento;



----------------------------------------------------------------------------------------------




--Escuela:
/* CONSULTAS DE LA BASE DE DATOS DE LA ESCUELA*/
USE Escuela;
-- 1. DISTINCT, GROUP BY, HAVING
-- Obtener la cantidad de grupos únicos por asignatura, solo donde la cantidad de alumnos sea mayor a 30
SELECT asignatura, COUNT(DISTINCT grupo) AS total_grupos
FROM grupo
GROUP BY asignatura
HAVING COUNT(DISTINCT grupo) > 2;


-- Obtener la cantidad de grupos únicos de las asignaturas 'Matemáticas' y 'Física'
SELECT asignatura, COUNT(DISTINCT grupo) AS total_grupos
FROM grupo
WHERE asignatura IN ('Matemáticas', 'Física')
GROUP BY asignatura;


-- Obtener la cantidad de grupos únicos por asignatura, solo donde la cantidad de alumnos sea menor a 40
SELECT asignatura, COUNT(DISTINCT grupo) AS total_grupos
FROM grupo
GROUP BY asignatura
HAVING COUNT(DISTINCT grupo) < 4;


-- 2. LIMIT, ORDER BY, AND
-- Obtener los primeros 5 estudiantes con edad mayor a 20 y ordenarlos por nombre en orden ascendente
SELECT * FROM estudiante
WHERE edad > 20
ORDER BY nombre ASC
LIMIT 5;


-- Obtener los 10 primeros registros de materias ordenados por nombre de forma descendente
SELECT * FROM materia
ORDER BY nombre DESC
LIMIT 10;


-- Obtener los primeros 3 maestros con más de 5 años de experiencia, ordenados por experiencia descendente
SELECT * FROM maestro
WHERE años_experiencia > 5
ORDER BY años_experiencia DESC
LIMIT 3;


-- 3. LIKE, OR, IN
-- Obtener estudiantes cuyo nombre empiece con 'A' o contenga 'José', y que pertenezcan a los grupos 'A1' o 'B2'
SELECT * FROM estudiante
WHERE (nombre LIKE 'A%' OR nombre LIKE '%Juan%')
AND id_grupo IN ('1', '20');


-- Obtener las materias cuyo nombre contenga 'Matemáticas' o 'Ciencias'
SELECT * FROM materia
WHERE nombre LIKE '%Matemáticas%' OR nombre LIKE '%Ciencias%';


-- Obtener los estudiantes con nombre que contiene 'Juan' o 'Carlos' y cuyo correo contiene 'gmail'
SELECT * FROM estudiante
WHERE (nombre LIKE '%Juan%' OR nombre LIKE '%Carlos%')
AND correo LIKE '%@_______.com%';


-- 4. BETWEEN, AND, GROUP BY
-- Obtener el número de estudiantes por grupo, solo para los grupos con más de 30 alumnos y edades entre 18 y 25 años
SELECT id_grupo, COUNT(*) AS total_estudiantes
FROM estudiante
WHERE edad BETWEEN 18 AND 25
AND id_grupo IN (
    SELECT id_grupo 
    FROM grupo
    WHERE cantidad_alumnos > 30
)
GROUP BY id_grupo;


-- Obtener los grupos con más de 30 alumnos y que estén en el horario entre '9:00' y '12:00'
SELECT id_grupo, COUNT(*) AS total_estudiantes
FROM estudiante
WHERE id_grupo IN (
    SELECT id_grupo 
    FROM grupo
    WHERE cantidad_alumnos > 30
    AND horario BETWEEN '9:00' AND '12:00'
)
GROUP BY id_grupo;


-- Obtener el número total de alumnos por grupo, solo para edades entre 18 y 25 años, y cantidad de alumnos mayor a 20
SELECT id_grupo, COUNT(*) AS total_estudiantes
FROM estudiante
WHERE edad BETWEEN 18 AND 25
AND id_grupo IN (
    SELECT id_grupo 
    FROM grupo
    WHERE cantidad_alumnos > 20
)
GROUP BY id_grupo;
-- 5. MIN, MAX, GROUP BY
-- Obtener el grupo con el menor y mayor número de alumnos por asignatura
SELECT asignatura, MIN(cantidad_alumnos) AS min_alumnos, MAX(cantidad_alumnos) AS max_alumnos
FROM grupo
GROUP BY asignatura;


-- Obtener el grupo con el menor y mayor número de estudiantes por asignatura, solo para asignaturas con más de 10 grupos
SELECT asignatura, MIN(cantidad_alumnos) AS min_alumnos, MAX(cantidad_alumnos) AS max_alumnos
FROM grupo
GROUP BY asignatura
HAVING COUNT(grupo) > 10;


-- Obtener el grupo con la menor y mayor cantidad de alumnos, solo para las asignaturas de 'Ciencias'
SELECT asignatura, MIN(cantidad_alumnos) AS min_alumnos, MAX(cantidad_alumnos) AS max_alumnos
FROM grupo
WHERE asignatura = 'Ciencias'
GROUP BY asignatura;


-- 6. SUM, AVG, HAVING
-- Obtener la suma total de alumnos y el promedio de alumnos por asignatura, solo para asignaturas con más de 50 alumnos en total
SELECT asignatura, SUM(cantidad_alumnos) AS total_alumnos, AVG(cantidad_alumnos) AS promedio_alumnos
FROM grupo
GROUP BY asignatura
HAVING SUM(cantidad_alumnos) > 50;


-- Obtener la suma de alumnos y el promedio por asignatura, solo para grupos con más de 30 alumnos
SELECT asignatura, SUM(cantidad_alumnos) AS total_alumnos, AVG(cantidad_alumnos) AS promedio_alumnos
FROM grupo
GROUP BY asignatura
HAVING AVG(cantidad_alumnos) > 30;


-- Obtener la suma de alumnos y el promedio de los grupos, solo para asignaturas con al menos 3 grupos
SELECT asignatura, SUM(cantidad_alumnos) AS total_alumnos, AVG(cantidad_alumnos) AS promedio_alumnos
FROM grupo
GROUP BY asignatura
HAVING COUNT(grupo) >= 3;


-- 7. CASE, COUNT, GROUP BY
-- 1. Sumar y contar alumnos por asignatura, solo para asignaturas con más de 50 alumnos en total
SELECT 
    asignatura,
    COUNT(CASE WHEN cantidad_alumnos > 50 THEN 1 END) AS asignaturas_mas_50, 
    SUM(cantidad_alumnos) AS total_alumnos
FROM grupo
GROUP BY asignatura
HAVING total_alumnos > 50;


-- 2. Sumar y contar alumnos por asignatura, solo para grupos con más de 30 alumnos
SELECT 
    asignatura,
    COUNT(CASE WHEN cantidad_alumnos > 30 THEN 1 END) AS grupos_mas_30, 
    SUM(cantidad_alumnos) AS total_alumnos
FROM grupo
GROUP BY asignatura
HAVING grupos_mas_30 > 0;


-- 3. Contar grupos por asignatura, solo para asignaturas con al menos 3 grupos
SELECT 
    asignatura,
    COUNT(id_grupo) AS total_grupos, 
    SUM(cantidad_alumnos) AS total_alumnos
FROM grupo
GROUP BY asignatura
HAVING total_grupos >= 3;


-- IFNULL, COUNT, IN
-- Contar el número de estudiantes por grupo, considerando como "0" a aquellos estudiantes sin grupo asignado
SELECT id_grupo, COUNT(IFNULL(id_estudiante, 0)) AS total_estudiantes
FROM estudiante
GROUP BY id_grupo
HAVING id_grupo IN (1, 2, 3);


-- Contar los estudiantes con teléfono registrado, considerando como "0" aquellos sin teléfono
SELECT id_estudiante, COUNT(IFNULL(telefono, 0)) AS total_con_telefono
FROM estudiante
GROUP BY id_estudiante;


-- Contar los estudiantes en los grupos A1 y B1, considerando como "0" a aquellos sin asignación de grupo
SELECT id_grupo, COUNT(IFNULL(id_estudiante, 0)) AS total_estudiantes
FROM estudiante
WHERE id_grupo IN ('A1', 'B1')
GROUP BY id_grupo;


-- 9. CONCAT, UPPER, LOWER
-- 1. Obtener el nombre de los estudiantes en mayúsculas y ordenarlos por el nombre completo (sin apellido)
SELECT 
    CONCAT(UPPER(nombre)) AS nombre_completo
FROM estudiante
ORDER BY nombre_completo ASC
LIMIT 0, 1000;


-- 2. Concatenar el nombre del estudiante con la carrera en minúsculas y ordenarlos
SELECT 
    CONCAT(LOWER(nombre), ' - ', LOWER(carrera)) AS nombre_carrera
FROM estudiante
ORDER BY nombre_carrera ASC
LIMIT 0, 1000;


-- 3. Concatenar el nombre con la carrera en mayúsculas y minúsculas, y ordenarlos por carrera
SELECT 
    CONCAT(UPPER(nombre), ' - ', LOWER(carrera)) AS nombre_carrera
FROM estudiante
ORDER BY carrera ASC
LIMIT 0, 1000;


-- 10. NOT, OFFSET, Operaciones matemáticas
-- 1. Contar el número de estudiantes por grupo, excluyendo aquellos cuyo número de alumnos sea menor a 20, 
-- y multiplicar el total de estudiantes por 2. Usar OFFSET para omitir los primeros 10 resultados.
SELECT 
    id_grupo, 
    COUNT(*) * 2 AS estudiantes_multiplicados
FROM estudiante
WHERE id_grupo NOT IN (SELECT id_grupo FROM grupo WHERE cantidad_alumnos < 20)
GROUP BY id_grupo
LIMIT 5 OFFSET 10;


-- 2. Calcular el promedio de alumnos por grupo, excluyendo los grupos con menos de 30 alumnos, 
-- y multiplicar el promedio por 1.5. Usar OFFSET para omitir los primeros 5 resultados.
SELECT 
    id_grupo, 
    AVG(cantidad_alumnos) * 1.5 AS promedio_multiplicado
FROM grupo
WHERE cantidad_alumnos NOT IN (SELECT cantidad_alumnos FROM grupo WHERE cantidad_alumnos < 30)
GROUP BY id_grupo
LIMIT 5 OFFSET 5;


-- 3. Obtener la suma total de estudiantes por grupo, excluyendo aquellos con horario entre '9:00' y '12:00', 
-- y multiplicar la suma por 3. Usar OFFSET para omitir los primeros 3 resultados.
SELECT 
    id_grupo, 
    SUM(cantidad_alumnos) * 3 AS total_estudiantes_multiplicados
FROM grupo
WHERE id_grupo NOT IN (SELECT id_grupo FROM grupo WHERE horario BETWEEN '9:00' AND '12:00')
GROUP BY id_grupo
LIMIT 5 OFFSET 3;



---------------------------------------------------------------------------------------------


--Liga de fútbol:
/* CONSULTAS DE LA BASE DE DATOS DE LA LIGA_FUTBOL*/
USE Liga_futbol;
-- 1: DISTINCT, LIMIT, ORDER BY
-- 1. Obtener los equipos distintos, ordenados por el nombre en orden ascendente, limitando a 5 resultados.
SELECT DISTINCT nombre
FROM equipo
ORDER BY nombre ASC
LIMIT 5;


-- 2. Obtener los jugadores distintos que pertenecen a equipos con más de 15 jugadores, ordenados por su edad en orden descendente, limitando a los primeros 10.
SELECT DISTINCT edad
FROM jugador
WHERE id_equipo IN (SELECT id_equipo FROM equipo WHERE numero_jugadores > 15)
ORDER BY edad DESC
LIMIT 10;


-- 3. Obtener las categorías distintas, ordenadas por edad en orden ascendente, limitando a 3 categorías.
SELECT DISTINCT divisiones,edad
FROM categoria
ORDER BY edad ASC
LIMIT 3;


-- 2: Operadores de comparación, LIKE, BETWEEN, AND
-- 1. Obtener los jugadores cuyo nombre contenga 'J' y cuya edad esté entre 20 y 30 años, y que pertenezcan a un equipo con más de 10 jugadores.
SELECT nombre
FROM jugador
WHERE nombre LIKE '%J%' 
AND edad BETWEEN 20 AND 30 
AND id_equipo IN (SELECT id_equipo FROM equipo WHERE numero_jugadores > 10);


-- 2. Obtener los árbitros cuyo nombre contenga 'Carlos' y cuyo precio esté entre 200 y 500, y su experiencia sea mayor a 5 años.
SELECT nombre, precio, experiencia
FROM arbitro
WHERE nombre LIKE '%Carlos%'
AND precio BETWEEN 200 AND 500
AND experiencia > 5;


-- 3. Obtener los equipos que tienen más de 15 jugadores y han jugado entre 5 y 20 partidos.
SELECT nombre, numero_jugadores, partidos_jugados
FROM equipo
WHERE numero_jugadores > 15 
AND partidos_jugados BETWEEN 5 AND 20;


-- 3: IN, Operaciones matemáticas, MAX, SUM
-- 1. Obtener el total de partidos jugados por los equipos con IDs 1, 2 y 3, y el máximo número de partidos ganados.
SELECT id_equipo, SUM(partidos_jugados) AS total_partidos, MAX(partidos_ganados) AS max_partidos_ganados
FROM equipo
WHERE id_equipo IN (1, 2, 3)
GROUP BY id_equipo;


-- 2. Obtener la suma de edades y el máximo número de jugadores de los equipos que tienen entre 10 y 20 jugadores.
SELECT id_equipo, SUM(edad) AS suma_edades, MAX(fecha_nacimiento) AS jugador_grande
FROM jugador
WHERE id_equipo IN (SELECT id_equipo FROM equipo WHERE numero_jugadores BETWEEN 10 AND 20)
GROUP BY id_equipo
LIMIT 1000;




-- 3. Obtener el total de árbitros contratados y el máximo precio de contratación para árbitros con más de 5 años de experiencia.
SELECT COUNT(*) AS total_arbitros, MAX(precio) AS max_precio
FROM arbitro
WHERE experiencia > 5;
-- 4: COUNT, AVG, GROUP BY, HAVING
-- 1. Obtener el número de jugadores por equipo y el promedio de su edad, solo para equipos con un promedio de edad mayor a 25.
SELECT id_equipo, COUNT(id_jugador) AS total_jugadores, AVG(edad) AS promedio_edad
FROM jugador
GROUP BY id_equipo
HAVING AVG(edad) > 25;


-- 2. Obtener el número total de árbitros y el precio promedio de los árbitros por experiencia, solo para árbitros con más de 5 años de experiencia.
SELECT experiencia, COUNT(id_arbitro) AS total_arbitros, AVG(precio) AS precio_promedio
FROM arbitro
GROUP BY experiencia
HAVING AVG(precio) > 100;


-- 3. Obtener el número de equipos y el promedio de jugadores por categoría, solo para categorías con más de 2 equipos.
SELECT id_categoria, COUNT(id_equipo) AS total_equipos, AVG(numero_jugadores) AS promedio_jugadores
FROM equipo
GROUP BY id_categoria
HAVING COUNT(id_equipo) > 2;


-- 5: CONCAT, UPPER, LOWER, CASE
-- 1. Obtener el nombre y posición de los jugadores, concatenando el nombre en mayúsculas y la posición en minúsculas.
SELECT CONCAT(UPPER(nombre), ' ', LOWER(posicion)) AS nombre_posicion
FROM jugador;


-- 2. Obtener el nombre de los árbitros y clasificarlo como "Experto", "Intermedio" o "Nuevo" según su experiencia, y mostrar el nombre en mayúsculas.
SELECT CONCAT(UPPER(nombre), ' ', CASE 
WHEN experiencia > 10 THEN 'Experto' 
WHEN experiencia BETWEEN 5 AND 10 THEN 'Intermedio' 
ELSE 'Nuevo' 
END) AS arbitro_clasificado
FROM arbitro;


-- 3. Obtener el nombre de los equipos y mostrarlo en mayúsculas, junto con el número de jugadores en minúsculas.
SELECT CONCAT(UPPER(nombre), ' - ', LOWER(numero_jugadores)) AS equipo_detalle
FROM equipo;


-- 6: IFNULL, GROUP BY, HAVING
-- 1. Obtener el número total de jugadores por equipo, reemplazando los valores nulos de edad por 0, solo para equipos con más de 10 jugadores.
SELECT id_equipo, COUNT(id_jugador) AS total_jugadores, IFNULL(SUM(edad), 0) AS total_edad
FROM jugador
GROUP BY id_equipo
HAVING COUNT(id_jugador) > 10;


-- 2. Obtener el precio total de árbitros por experiencia, reemplazando los valores nulos de precio por 0, solo para árbitros con más de 5 años de experiencia.
SELECT experiencia, COUNT(id_arbitro) AS total_arbitros, IFNULL(SUM(precio), 0) AS total_precio
FROM arbitro
GROUP BY experiencia
HAVING COUNT(id_arbitro) > 5;


-- 3. Obtener el número total de partidos jugados por equipo, reemplazando los valores nulos de partidos ganados por 0, solo para equipos que han jugado más de 5 partidos.
SELECT id_equipo, 
(SELECT COUNT(*) FROM jugador WHERE jugador.id_equipo = equipo.id_equipo) AS total_jugadores, 
IFNULL(SUM(partidos_jugados), 0) AS total_partidos
FROM equipo
GROUP BY id_equipo
HAVING total_partidos > 5
LIMIT 1000;

-------------------------------------------------------------------------------------------------


--Juego:
/* CONSULTAS DE LA BASE DE DATOS DEL JUEGO*/
USE Juego;


-- 3 DISTINC
-- 1. Mostrar objetos únicos en el inventario
SELECT DISTINCT nombre FROM objetos;


-- 2. Mostrar niveles únicos
SELECT DISTINCT dificultad FROM niveles;


-- 3. Mostrar jugadores únicos
SELECT DISTINCT nombre FROM jugador;


-- 3 LIMIT
-- 1. Mostrar los primeros 5 objetos
SELECT * FROM objetos LIMIT 5;


-- 2. Mostrar los primeros 3 niveles
SELECT * FROM niveles LIMIT 3;


-- 3. Mostrar los primeros 4 enemigos
SELECT * FROM enemigos LIMIT 4;


-- 3 ODER BY
-- 1. Ordenar objetos por nombre ascendente
SELECT * FROM objetos ORDER BY nombre ASC;


-- 2. Ordenar jugadores por nivel descendente
SELECT * FROM jugador ORDER BY nivel DESC;


-- 3. Ordenar enemigos por nombre ascendente
SELECT * FROM enemigos ORDER BY nombre ASC;


-- 3 Operadores de comparación(3, los que sean)
-- 1. Mostrar objetos con cantidad mayor a 5
SELECT * FROM inventario WHERE cantidad > 5;


-- 2. Mostrar enemigos con nivel mayor o igual a 3
SELECT * FROM enemigos WHERE id_nivel >= 3;


-- 3. Mostrar jugadores con nivel menor a 10
SELECT * FROM jugador WHERE nivel < 10;


-- 3 LIKE
-- 1. Buscar objetos con nombre que contiene 'Espada'
SELECT * FROM objetos WHERE nombre LIKE '%Espada%';


-- 2. Buscar jugadores cuyo nombre empieza con 'A'
SELECT * FROM jugador WHERE nombre LIKE 'A%';


-- 3. Buscar habilidades que contienen la palabra 'fuerza'
SELECT * FROM habilidades WHERE nombre LIKE '%fuerza%';


-- 3 BETWEEN
-- 1. Mostrar enemigos con nivel entre 3 y 5
SELECT * FROM enemigos WHERE id_nivel BETWEEN 3 AND 5;


-- 2. Mostrar jugadores con nivel entre 1 y 10
SELECT * FROM jugador WHERE nivel BETWEEN 1 AND 10;


-- 3. Mostrar objetos con id entre 10 y 20
SELECT * FROM objetos WHERE id_objeto BETWEEN 10 AND 20;


-- 3 AND
-- 1. Mostrar jugadores con nivel entre 5 y 10, y que tengan un inventario
SELECT * FROM jugador WHERE nivel BETWEEN 5 AND 10 AND id_inventario IS NOT NULL;


-- 2. Mostrar enemigos con nombre que contenga 'Goblin' y nivel mayor a 3
SELECT * FROM enemigos WHERE nombre LIKE '%Goblin%' AND id_nivel > 3;


-- 3. Mostrar habilidades con nombre que contenga 'magia' y que pertenezcan a jugadores con id mayor a 1
SELECT * FROM habilidades WHERE nombre LIKE '%magia%' AND id_jugador > 1;


-- 3 OR
-- 1. Mostrar jugadores con nivel mayor a 10 o que tengan un inventario
SELECT * FROM jugador WHERE nivel > 10 OR id_inventario IS NOT NULL;


-- 2. Mostrar objetos con nombre que contenga 'Espada' o 'Escudo'
SELECT * FROM objetos WHERE nombre LIKE '%Espada%' OR nombre LIKE '%Escudo%';


-- 3. Mostrar enemigos de nivel 1 o 2
SELECT * FROM enemigos WHERE id_nivel = 1 OR id_nivel = 2;


-- 3 NOT
-- 1. Mostrar objetos cuyo nombre no contenga 'Espada'
SELECT * FROM objetos WHERE nombre NOT LIKE '%Espada%';


-- 2. Mostrar jugadores cuyo nivel no sea 5
SELECT * FROM jugador WHERE nivel NOT LIKE 5;


-- 3. Mostrar enemigos cuyo nivel no sea 3
SELECT * FROM enemigos WHERE id_nivel NOT LIKE 3;


-- 3 IN
-- 1. Mostrar objetos con id 1, 2 o 3
SELECT * FROM objetos WHERE id_objeto IN (1, 2, 3);


-- 2. Mostrar jugadores con niveles 1, 2 o 3
SELECT * FROM jugador WHERE nivel IN (1, 2, 3);


-- 3. Mostrar enemigos de niveles 1, 2 o 3
SELECT * FROM enemigos WHERE id_nivel IN (1, 2, 3);


-- 3 Operaciones matemáticas(las que sean, 3)
-- 1. Multiplicar la cantidad de objetos por 2
SELECT nombre, cantidad * 2 AS cantidad_doblada FROM objetos;


-- 2. Sumar cantidad de objetos y enemigos
SELECT SUM(cantidad) + (SELECT COUNT(*) FROM enemigos) AS total FROM inventario;


-- 3. Restar el nivel de los jugadores de su cantidad de objetos
SELECT nombre, nivel - (SELECT cantidad FROM inventario WHERE id_inventario = jugador.id_inventario) AS diferencia FROM jugador;


-- 3 MIN
-- 1. Mostrar el nivel mínimo de los jugadores
SELECT MIN(nivel) FROM jugador;


-- 2. Mostrar la cantidad mínima de objetos en inventario
SELECT MIN(cantidad) FROM inventario;


-- 3. Mostrar el nivel mínimo de los enemigos
SELECT MIN(id_nivel) FROM enemigos;


-- 3 MAX
-- 1. Mostrar el nivel máximo de los jugadores
SELECT MAX(nivel) FROM jugador;


-- 2. Mostrar la cantidad máxima de objetos en inventario
SELECT MAX(cantidad) FROM inventario;


-- 3. Mostrar el nivel máximo de los enemigos
SELECT MAX(id_nivel) FROM enemigos;


-- 3 COUNT
-- 1. Contar el número de objetos
SELECT COUNT(*) FROM objetos;


-- 2. Contar el número de jugadores con nivel mayor a 5
SELECT COUNT(*) FROM jugador WHERE nivel > 5;


-- 3. Contar el número de enemigos en nivel 1
SELECT COUNT(*) FROM enemigos WHERE id_nivel = 1;


-- 3 SUM
-- 1. Sumar la cantidad total de objetos
SELECT SUM(cantidad) FROM inventario;


-- 2. Sumar el nivel de todos los jugadores
SELECT SUM(nivel) FROM jugador;


-- 3. Sumar la cantidad de objetos con id mayor a 10
SELECT SUM(cantidad) FROM inventario WHERE id_objeto > 10;


-- 3 AVG
-- 1. Promedio de nivel de los jugadores
SELECT AVG(nivel) FROM jugador;


-- 2. Promedio de cantidad de objetos en inventario
SELECT AVG(cantidad) FROM inventario;


-- 3. Promedio de nivel de los enemigos
SELECT AVG(id_nivel) FROM enemigos;


-- 3 CONCAT
-- 1. Concatenar nombre de jugador y nivel
SELECT CONCAT(nombre, ' - Nivel: ', nivel) FROM jugador;


-- 2. Concatenar tipo de ropa y jugador
SELECT CONCAT(tipo, ' - ', (SELECT nombre FROM jugador WHERE id_jugador = ropa.id_jugador)) FROM ropa;


-- 3. Concatenar nombre de habilidad y descripción
SELECT CONCAT(nombre, ': ', descripcion) FROM habilidades;


-- 3 UPPER
-- 1. Convertir nombres de jugadores a mayúsculas
SELECT UPPER(nombre) FROM jugador;


-- 2. Convertir nombres de enemigos a mayúsculas
SELECT UPPER(nombre) FROM enemigos;


-- 3. Convertir nombres de objetos a mayúsculas
SELECT UPPER(nombre) FROM objetos;


-- 3 LOWER
-- 1. Convertir nombres de jugadores a minúsculas
SELECT LOWER(nombre) FROM jugador;


-- 2. Convertir nombres de enemigos a minúsculas
SELECT LOWER(nombre) FROM enemigos;


-- 3. Convertir nombres de objetos a minúsculas
SELECT LOWER(nombre) FROM objetos;


-- 3 OFFSET
-- 1. Mostrar jugadores con un desplazamiento de 5
SELECT * FROM jugador LIMIT 5 OFFSET 5;


-- 2. Mostrar objetos con un desplazamiento de 3
SELECT * FROM objetos LIMIT 3 OFFSET 3;


-- 3. Mostrar enemigos con un desplazamiento de 2
SELECT * FROM enemigos LIMIT 2 OFFSET 2;


-- 3 GROUP BY y 3 HAVING
-- 1. Contar objetos por nombre, con más de 2 objetos
SELECT nombre, COUNT(*) FROM objetos GROUP BY nombre HAVING COUNT(*) > 2;


-- 2. Contar jugadores por nivel, con más de 3 jugadores en ese nivel
SELECT nivel, COUNT(*) FROM jugador GROUP BY nivel HAVING COUNT(*) > 3;


-- 3. Contar enemigos por nivel, con más de 5 enemigos
SELECT id_nivel, COUNT(*) FROM enemigos GROUP BY id_nivel HAVING COUNT(*) > 5;


-- 3 CASE
-- 1. Clasificar jugadores según su nivel
SELECT nombre, CASE WHEN nivel < 5 THEN 'Bajo' WHEN nivel BETWEEN 5 AND 10 THEN 'Medio' ELSE 'Alto' END FROM jugador;


-- 2. Clasificar enemigos según su nivel
SELECT nombre, CASE WHEN id_nivel < 3 THEN 'Fácil' ELSE 'Difícil' END FROM enemigos;


-- 3. Clasificar objetos según cantidad
SELECT nombre, CASE WHEN cantidad > 5 THEN 'Suficiente' ELSE 'Poco' END FROM objetos;


-- 3 IFFNULL
-- 1. Mostrar nombre del jugador o "Sin Nombre"
SELECT IFNULL(nombre, 'Sin Nombre')as sin_nombre FROM jugador;


-- 2. Mostrar cantidad de objetos o "No disponible"
SELECT IFNULL(cantidad, 'No disponible')as no_disponibles FROM inventario;


-- 3. Mostrar descripción de enemigos o "No especificada"
SELECT IFNULL(nombre, 'sin nombre')as sin_nombre FROM enemigos;
