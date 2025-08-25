-- SUBQUERIES DE TIENDA DEPARTAMENTAL.
-- 1: Cliente con mayor número de ventas.
select nombre 
from cliente
where id_cliente=(
  select id_cliente
  from ventas
  group by id_cliente
  order by sum(cantidad_ventas)desc
  limit 1
);

-- 2: Artículos más caros por encima del promedio.
select nombre,precio
from articulo
where precio>(
select avg(precio)
from articulo
);

-- 3: Artículos que se han vendido y cual era su precio.
select nombre, precio
from articulo
where id_articulo in(
  select id_articulo
  from ventas
);

--  4: Articulo mas caro de todos.
select nombre,precio
from articulo 
where precio=(
select max(precio)
from articulo
);

-- 5: Nombre de los clientes que han realizado mas de una compra.
select nombre 
from cliente
where id_cliente in(
select distinct id_cliente
from ventas
);

---------------------------------------------------------------------------------
-- SUBQUERIES DE LIGA DE FUTBOL.
-- 1: NOMBRE DE LOS EQUIPOS QUE HAN JUGADO EL PROMEDIO DE LOS PARTIDOS
select nombre
from equipo
where partidos_ganados>(
  select avg(partidos_ganados)
  from equipo
);

-- 2: Nombre del los equipo con mas partidos ganados.
select nombre,partidos_ganados
from equipo
where partidos_ganados=(
  select max(partidos_ganados)
  from equipo
);

-- 3: Precio superior al promedio de el costo de un arbitro.
select nombre,precio
from arbitro
where precio>(
select avg(precio)
from arbitro
);

-- 4: Edad y ombre del jugador con mas partidos ganados.
select nombre,edad
from jugador
where id_jugador=(
  select id_jugador
  from jugador
  order by id_jugador desc
  limit 1
);
-- 5:Edad promedio de los jugadores de futbol.
select avg(edad)as edad_promedio
from jugador
where edad in(
  select edad
  from jugador
);
------------------------------------
-- SUBQUERIES DE LA ESCUELA.

-- 1 :Nombre de los maestros con 5 años de experiencia en "Matematicas aplicadas".
select nombre,especialidad,años_experiencia 
from maestro
where id_maestro in (
  select id_maestro
  from materia
  where nombre='Matemáticas Aplicadas'
);

-- 2: Nombre de las materias que tienen asignado un maestro con especialidad en "Ciberseguridad".
select nombre,id_maestro
from materia
where id_maestro in (
    select id_maestro
    from maestro
    where especialidad = 'Ciberseguridad'
);

-- 3: Nombre de los estudiantes que cursan materias en el horario de "08:00-09:00".
select nombre
from estudiante
where id_materia in (
    select id_materia
    from materia
    where horario = '08:00-09:00'
);

-- 4: Nombre de las materias que son impartidas en más de un grupo.
select nombre
from materia
where id_materia in (
    select id_materia
    from materia
    group by id_materia
    having COUNT(id_grupo) >= 1
);

-- 5: Nombre de las personas que no estan estudiando "filosofia".
select nombre
from estudiante
where id_materia not in (
    select id_materia
    from materia
    where nombre="Filosofía"
);
----------------------------------
-- SUBQUERIES DE JUEGOS.

-- 1: Nombres de los jugadores que tienen un nivel mayor que el nivel del jugador con ID 5.
select nombre
from jugador
where nivel > (
    select nivel
    from jugador
    where id_jugador = 5
);

-- 2: Objetos que tienen una cantidad mayor que la media de objetos en inventario.
select nombre
from objetos
where id_objeto IN (
    select id_objeto
    from inventario
    where cantidad > (
        select avg(cantidad)
        from inventario
    )
);

-- 3: Enemigos que pertenecen a un nivel con dificultad "Dificil".
select nombre
from enemigos
where id_nivel in (
    select id_nivel
    from niveles
    where dificultad='Difícil'
);

-- 4: Obtener los niveles que tienen mas de 5 enemigos.
select descripcion
from niveles
where id_nivel in (
    select id_nivel
    from enemigos
    group by id_nivel
    having count(id_enemigo)>5
);
-- 5: Jugadores que tienen al menos una habilidad que aumenta su fuerza.
select nombre
from jugador
where id_jugador in (
    select id_jugador
    from habilidades
    where descripcion like '%fuerza%'
);
