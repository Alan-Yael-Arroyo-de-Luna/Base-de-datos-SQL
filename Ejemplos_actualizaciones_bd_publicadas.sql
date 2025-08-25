-- Tienda departamental
-- inner join
select articulo.nombre as nombre_articulo, departamento.descripcion as descripcion
from articulo
inner join departamento on articulo.id_departamento=departamento.id_departamento;
--------------------------------
select compras.fecha_compra as fecha, articulo.nombre as nombre_articulo, compras.num_compras as cantidad
from compras
inner join articulo on compras.id_articulo=articulo.id_articulo;
--------------------------------------
-- right join
select departamento.descripcion as descripcion, articulo.nombre as nombre_articulo
from articulo
right join departamento on articulo.id_departamento = departamento.id_departamento;
----------------------------------
select proveedor.nombre_empresa as empresa, compras.num_compras as cantidad
from compras
right join proveedor on compras.id_articulo = proveedor.id_proveedor;
---------------------------------
-- left join
select articulo.nombre as nombre_articulo, ventas.cantidad_ventas as cantidad_venta
from articulo
left join ventas on articulo.id_articulo = ventas.id_articulo;
-------------------------------
select cliente.nombre as nombre_cliente, ventas.cantidad_ventas as cantidad_ventas
from cliente
left join ventas on cliente.id_cliente = ventas.id_cliente;
--------------------------------
-- Liga de futbol
-- inner join
select equipo.nombre as equipo, categoria.divisiones as division
from equipo
inner join categoria on equipo.id_categoria=categoria.id_categoria;
-----------------------------
select jugador.nombre as jugador, equipo.nombre as equipo
from jugador
inner join equipo on jugador.id_equipo=equipo.id_equipo;
----------------------------------
-- right join
select categoria.divisiones as division, equipo.nombre as equipo
from equipo
right join categoria on equipo.id_categoria=categoria.id_categoria;
---------------------------------
select arbitro.nombre as arbitro, arbitro.descripcion as descripcion
from arbitro
right join equipo on equipo.id_categoria=arbitro.id_arbitro;
----------------------------------
-- left join
select equipo.nombre as equipo, jugador.nombre as nom_jugador
from equipo
left join jugador on equipo.id_equipo=jugador.id_equipo;
-----------------------------------------
select jugador.nombre as jugador, equipo.nombre as equipo
from jugador
left join equipo on jugador.id_equipo=equipo.id_equipo;
---------------------------------
-- Escuela
-- inner join
select estudiante.nombre as estudiante, grupo.grupo, grupo.asignatura, grupo.aula
from estudiante
inner join grupo on estudiante.id_grupo = grupo.id_grupo;
-------------------------
SELECT e.nombre AS estudiante, m.nombre AS materia, ma.nombre AS maestro
FROM estudiante e
INNER JOIN materia m ON e.id_materia = m.id_materia
INNER JOIN maestro ma ON m.id_maestro = ma.id_maestro;
---------------------------
-- right join
select grupo.grupo, materia.nombre as materia
from grupo
right join materia on grupo.id_grupo = materia.id_grupo;
-----------------------
select maestro.nombre as maestro, materia.nombre as materia
from maestro
right join materia on maestro.id_maestro = materia.id_maestro;
---------------------------
-- left join
select estudiante.nombre as estudiante, materia.nombre as materia
from estudiante
left join materia on estudiante.id_materia = materia.id_materia;
--------------------------
select grupo.grupo, maestro.nombre as maestro
from grupo
left join maestro on grupo.id_grupo = maestro.id_maestro;
-----------------------------
-- juego
-- inner join
select jugador.nombre as jugador, objetos.nombre as objeto, inventario.cantidad
from jugador
inner join inventario on jugador.id_inventario=inventario.id_inventario
inner join objetos on inventario.id_objeto=objetos.id_objeto;
------------------------
select enemigos.nombre as enemigo, niveles.descripcion as nivel, niveles.dificultad
from enemigos
inner join niveles on enemigos.id_nivel=niveles.id_nivel;
-----------------------------
-- right join
select habilidades.nombre as habilidad, habilidades.descripcion, jugador.nombre as jugador
from jugador
right join habilidades on jugador.id_jugador=habilidades.id_jugador;
------------------------
select articulos.nombre as articulo, articulos.categoria, inventario.id_inventario
from inventario
right join articulos on inventario.id_inventario=articulos.id_inventario;
---------------------------
-- left join
select jugador.nombre as jugador, ropa.tipo as ropa
from jugador
left join ropa on jugador.id_jugador=ropa.id_jugador;
-------------------------------
select objetos.nombre as objeto, inventario.cantidad
from objetos
left join inventario on objetos.id_objeto=inventario.id_objeto;
