--Juego
DROP DATABASE IF EXISTS Juego;
create database Juego;
USE Juego;

CREATE TABLE objetos (
    id_objeto INT(11) PRIMARY KEY  auto_increment,
    nombre VARCHAR(100),
    descripcion TEXT
);
CREATE TABLE niveles (
    id_nivel INT(11) PRIMARY KEY  auto_increment,
    descripcion TEXT,
    dificultad VARCHAR(100)
    );
CREATE TABLE inventario (
    id_inventario INT(11) PRIMARY KEY  auto_increment,
    id_objeto INT(11),
    cantidad INT(11),
    FOREIGN KEY (id_objeto) REFERENCES objetos(id_objeto)
);
CREATE TABLE jugador (
    id_jugador INT(11) PRIMARY KEY  auto_increment,
    nombre VARCHAR(100),
    nivel INT(11),
    id_inventario INT(11),
    FOREIGN KEY (id_inventario) REFERENCES inventario(id_inventario)
);
CREATE TABLE enemigos (
    id_enemigo INT(11) PRIMARY KEY auto_increment,
    nombre VARCHAR(100),
    id_nivel INT(11),
    FOREIGN KEY (id_nivel) REFERENCES niveles(id_nivel)
);
CREATE TABLE ropa (
    id_ropa INT(11) PRIMARY KEY  auto_increment,
    tipo VARCHAR(100),
    id_jugador INT(11),
    FOREIGN KEY (id_jugador) REFERENCES jugador(id_jugador)
);
CREATE TABLE habilidades (
    id_habilidad INT(11) PRIMARY KEY  auto_increment,
    nombre VARCHAR(100),
    descripcion TEXT,
    id_jugador INT(11),
    FOREIGN KEY (id_jugador) REFERENCES jugador(id_jugador)
);
CREATE TABLE articulos (
    id_articulo INT(11) PRIMARY KEY  auto_increment,
    nombre VARCHAR(100),
    categoria VARCHAR(100),
    id_inventario INT(11),
    FOREIGN KEY (id_inventario) REFERENCES inventario(id_inventario)
);
INSERT INTO objetos (nombre, descripcion) VALUES
('Espada Legendaria', 'Una espada antigua con poderes místicos.'),
('Escudo del Valor', 'Un escudo que otorga una defensa inquebrantable.'),
('Poción de Curación', 'Recupera salud instantáneamente.'),
('Anillo de Invisibilidad', 'Permite al portador volverse invisible por un corto tiempo.'),
('Armadura de Dragón', 'Armadura resistente hecha de escamas de dragón.'),
('Botas de Velocidad', 'Aumenta la velocidad de movimiento.'),
('Arco Elven', 'Un arco fabricado por los elfos con precisión inigualable.'),
('Amuleto de Sabiduría', 'Aumenta la inteligencia y el conocimiento del portador.'),
('Daga Envenenada', 'Una daga que inflige daño por veneno a los enemigos.'),
('Cetro de Fuego', 'Un cetro que dispara bolas de fuego.'),
('Casco de la Fortuna', 'Aumenta la probabilidad de encontrar objetos raros.'),
('Cinturón de Fuerza', 'Aumenta la fuerza física del portador.'),
('Guantes de Agilidad', 'Mejora la destreza y la velocidad de ataque.'),
('Capa de Sombras', 'Permite al portador moverse sigilosamente.'),
('Orbe de Teletransportación', 'Permite al portador teletransportarse a lugares previamente visitados.');
INSERT INTO niveles (descripcion, dificultad) VALUES
('Nivel inicial con enemigos básicos', 'Fácil'),
('Nivel avanzado con enemigos desafiantes', 'Difícil'),
('Nivel intermedio con puzzles', 'Media'),
('Nivel de jefe final con múltiples fases', 'Extrema'),
('Nivel de tutorial para principiantes', 'Fácil'),
('Nivel de exploración con muchos secretos', 'Media'),
('Nivel de supervivencia contra oleadas de enemigos', 'Difícil'),
('Nivel de sigilo con enemigos patrullando', 'Media'),
('Nivel de resistencia con límite de tiempo', 'Difícil'),
('Nivel de plataforma con saltos complicados', 'Media'),
('Nivel de carrera contra otros jugadores', 'Fácil'),
('Nivel de defensa de torre con estrategia', 'Difícil'),
('Nivel de recolección de objetos en tiempo limitado', 'Media'),
('Nivel de combate con armas especiales', 'Difícil'),
('Nivel de acertijos con lógica avanzada', 'Extrema');
INSERT INTO inventario (id_objeto, cantidad) VALUES
(1, 10),
(2, 15),
(3, 8),
(4, 20),
(5, 5),
(6, 12),
(7, 7),
(8, 18),
(9, 11),
(10, 14),
(11, 9),
(12, 13),
(13, 6),
(14, 19),
(15, 16);
INSERT INTO jugador (nombre, nivel, id_inventario) VALUES
('Shadowhunter', 5, 1),
('Blaze Guardian', 8, 2),
('Starlight Paladin', 3, 3),
('Luna Knight', 10, 4),
('Arcane Wizard', 6, 5),
('Ironclad Warrior', 7, 6),
('Frostblade', 9, 7),
('Embermage', 4, 8),
('Crimson Archer', 2, 9),
('Thunderfist', 11, 10),
('Mystic Sage', 1, 11),
('Raven Sorceress', 12, 12),
('Dragonslayer', 13, 13),
('Starlight Paladin', 14, 14),
('Shadowhunter', 15, 15);
INSERT INTO enemigos (nombre, id_nivel) VALUES
('Goblin', 1),
('Troll', 2),
('Esqueleto', 3),
('Ogro', 4),
('Dragón', 5),
('Zombi', 6),
('Hechicero Oscuro', 7),
('Vampiro', 8),
('Hombre Lobo', 9),
('Elemental de Fuego', 10),
('Bestia Salvaje', 11),
('Serpiente Gigante', 12),
('Fantasma', 13),
('Gárgola', 14),
('Demonio', 15);
INSERT INTO ropa (tipo, id_jugador) VALUES
('Armadura de Cuero', 1),
('Capa de Invisibilidad', 2),
('Sombrero de Mago', 3),
('Botas de Velocidad', 4),
('Guantes de Fuerza', 5),
('Cota de Malla', 6),
('Casco de Guerrero', 7),
('Anillo de Protección', 8),
('Escudo de Dragón', 9),
('Pantalones de Camuflaje', 10),
('Túnica de Hechicero', 11),
('Amuleto de Sabiduría', 12),
('Cinturón de Poder', 13),
('Capa de Sombras', 14),
('Brazaletes de Agilidad', 15);
INSERT INTO habilidades (nombre, descripcion, id_jugador) VALUES
('Llamarada', 'Lanza una ráfaga de fuego al enemigo.', 1),
('Curación', 'Restaura la salud de un aliado.', 2),
('Teletransportación', 'Permite moverse instantáneamente a otro lugar.', 3),
('Escudo Mágico', 'Crea una barrera de protección.', 4),
('Rayo de Hielo', 'Congela al enemigo temporalmente.', 5),
('Invisibilidad', 'Vuelve al usuario invisible por un corto tiempo.', 6),
('Fuerza Descomunal', 'Aumenta la fuerza física significativamente.', 7),
('Invocación de Bestias', 'Invoca criaturas para que luchen a tu lado.', 8),
('Explosión Arcana', 'Causa una explosión de energía mágica.', 9),
('Veneno Mortal', 'Envenena al enemigo, causando daño con el tiempo.', 10),
('Resurrección', 'Revive a un aliado caído.', 11),
('Ráfaga de Viento', 'Empuja a los enemigos hacia atrás con una ráfaga de aire.', 12),
('Onda Sísmica', 'Provoca un terremoto que daña a los enemigos cercanos.', 13),
('Lluvia de Flechas', 'Dispara una serie de flechas desde el cielo.', 14),
('Escudo de Energía', 'Crea una barrera que absorbe el daño.', 15);
INSERT INTO articulos (nombre, categoria, id_inventario) VALUES
('Poción de Curación', 'Poción', 1),
('Antorcha', 'Herramienta', 2),
('Llave Maestra', 'Llave', 3),
('Gema Mágica', 'Objeto Mágico', 4),
('Mapa del Tesoro', 'Mapa', 5),
('Pergamino Antiguo', 'Documento', 6),
('Cristal de Energía', 'Objeto Mágico', 7),
('Botella de Agua', 'Provisión', 8),
('Herramienta de Minería', 'Herramienta', 9),
('Cuerda', 'Herramienta', 10),
('Lanterna', 'Herramienta', 11),
('Poción de Mana', 'Poción', 12),
('Botas de Salto', 'Equipamiento', 13),
('Escudo de Madera', 'Equipamiento', 14),
('Capa de Invisibilidad', 'Equipamiento', 15);


-----------------------------------------------------------------------
--Liga de Fútbol.
DROP DATABASE IF EXISTS Liga_futbol;
create database Liga_futbol;
USE Liga_futbol;
CREATE TABLE categoria (
    id_categoria INT(11) PRIMARY KEY auto_increment,
    edad INT(11),
    genero VARCHAR(50),
    divisiones VARCHAR(100)
);

CREATE TABLE equipo (
    id_equipo INT(11) PRIMARY KEY auto_increment,
    nombre VARCHAR(100),
    numero_jugadores INT(11),
    entrenador VARCHAR(100),
    id_categoria INT(11),
    partidos_jugados INT(11),
    partidos_ganados INT(11),
    FOREIGN KEY (id_categoria) REFERENCES categoria(id_categoria),
    FOREIGN KEY (id_categoria) REFERENCES categoria(id_categoria)
);

CREATE TABLE arbitro (
    id_arbitro INT(11) PRIMARY KEY auto_increment,
    nombre VARCHAR(100),
    experiencia INT(11),
    descripcion TEXT,
    precio DECIMAL(10,2)
);

CREATE TABLE jugador (
    id_jugador INT(11) PRIMARY KEY auto_increment,
    nombre VARCHAR(100),
    edad INT(11),
    posicion VARCHAR(50),
    fecha_nacimiento DATE,
    id_equipo INT(11),
    FOREIGN KEY (id_equipo) REFERENCES equipo(id_equipo)
);
INSERT INTO categoria (edad, genero, divisiones) VALUES
(20, 'Masculino', 'División A'),
(22, 'Femenino', 'División B'),
(21, 'Masculino', 'División C'),
(23, 'Femenino', 'División D'),
(19, 'Masculino', 'División E'),
(24, 'Femenino', 'División F'),
(20, 'Masculino', 'División G'),
(22, 'Femenino', 'División H'),
(21, 'Masculino', 'División I'),
(23, 'Femenino', 'División J'),
(19, 'Masculino', 'División K'),
(24, 'Femenino', 'División L'),
(20, 'Masculino', 'División M'),
(22, 'Femenino', 'División N'),
(21, 'Masculino', 'División O');
INSERT INTO equipo (nombre, numero_jugadores, entrenador, id_categoria, partidos_jugados, partidos_ganados) VALUES
('Equipo A', 11, 'Entrenador A', 1, 20, 15),
('Equipo B', 12, 'Entrenador B', 2, 18, 12),
('Equipo C', 10, 'Entrenador C', 3, 22, 14),
('Equipo D', 9, 'Entrenador D', 4, 16, 10),
('Equipo E', 13, 'Entrenador E', 5, 19, 13),
('Equipo F', 11, 'Entrenador F', 6, 17, 11),
('Equipo G', 12, 'Entrenador G', 7, 21, 16),
('Equipo H', 10, 'Entrenador H', 8, 23, 18),
('Equipo I', 14, 'Entrenador I', 9, 20, 14),
('Equipo J', 11, 'Entrenador J', 10, 18, 12),
('Equipo K', 13, 'Entrenador K', 11, 22, 17),
('Equipo L', 12, 'Entrenador L', 12, 19, 13),
('Equipo M', 10, 'Entrenador M', 13, 21, 16),
('Equipo N', 9, 'Entrenador N', 14, 17, 11),
('Equipo O', 11, 'Entrenador O', 15, 16, 10);
INSERT INTO arbitro (nombre, experiencia, descripcion, precio) VALUES
('Servicio A', 5, 'Descripción del Servicio A', 150.50),
('Servicio B', 3, 'Descripción del Servicio B', 120.00),
('Servicio C', 10, 'Descripción del Servicio C', 200.75),
('Servicio D', 7, 'Descripción del Servicio D', 180.00),
('Servicio E', 8, 'Descripción del Servicio E', 175.25),
('Servicio F', 2, 'Descripción del Servicio F', 110.40),
('Servicio G', 6, 'Descripción del Servicio G', 160.00),
('Servicio H', 4, 'Descripción del Servicio H', 130.75),
('Servicio I', 9, 'Descripción del Servicio I', 190.90),
('Servicio J', 1, 'Descripción del Servicio J', 100.00),
('Servicio K', 11, 'Descripción del Servicio K', 210.60),
('Servicio L', 5, 'Descripción del Servicio L', 140.50),
('Servicio M', 3, 'Descripción del Servicio M', 170.25),
('Servicio N', 7, 'Descripción del Servicio N', 195.80),
('Servicio O', 4, 'Descripción del Servicio O', 155.75);
INSERT INTO jugador (nombre, edad, posicion, fecha_nacimiento, id_equipo) VALUES
('Juan Pérez', 25, 'Delantero', '2000-01-10', 1),
('Ana López', 23, 'Defensa', '2002-02-15', 2),
('Elena Ortiz', 27, 'Mediocampista', '1998-03-20', 3),
('María Rodríguez', 24, 'Portero', '2001-04-25', 4),
('Luis Hernández', 22, 'Delantero', '2003-05-30', 5),
('Sofía Martínez', 26, 'Defensa', '1999-06-05', 6),
('Carlos González', 21, 'Mediocampista', '2004-07-10', 7),
('Valeria Sánchez', 28, 'Portero', '1997-08-15', 8),
('Andrés Flores', 29, 'Delantero', '1996-09-20', 9),
('Laura Ruiz', 24, 'Defensa', '2001-10-25', 10),
('Miguel Torres', 22, 'Mediocampista', '2003-11-30', 11),
('Lucía Jiménez', 23, 'Portero', '2002-12-05', 12),
('Diego Ramírez', 25, 'Delantero', '2000-01-10', 13),
('Elena Ortiz', 27, 'Defensa', '1998-02-15', 14),
('Juan Pérez', 21, 'Mediocampista', '2004-03-20', 15);


----------------------------------------------------------------------------------------------------------------------
--Escuela.
DROP DATABASE IF EXISTS Escuela;
create database Escuela;
USE Escuela;
CREATE TABLE grupo (
    id_grupo INT PRIMARY KEY auto_increment,
    cantidad_alumnos INT,
    grupo VARCHAR(50),
    asignatura VARCHAR(100),
    aula VARCHAR(50),
    horario VARCHAR(50)
);
CREATE TABLE maestro (
    id_maestro INT PRIMARY KEY auto_increment,
    nombre VARCHAR(100),
    años_experiencia INT,
    especialidad VARCHAR(100),
    telefono VARCHAR(15),
    direccion TEXT
);
CREATE TABLE materia (
    id_materia INT PRIMARY KEY auto_increment,
    nombre VARCHAR(100),
    id_grupo INT,
    id_maestro INT,
    aula VARCHAR(50),
    horario VARCHAR(50),
    FOREIGN KEY (id_grupo) REFERENCES grupo(id_grupo),
    FOREIGN KEY (id_maestro) REFERENCES maestro(id_maestro)
);
CREATE TABLE estudiante (
    id_estudiante INT PRIMARY KEY auto_increment,
    nombre VARCHAR(100),
    carrera VARCHAR(100),
    edad INT,
    telefono VARCHAR(15),
    direccion TEXT,
    correo VARCHAR(100),
    id_grupo INT,
    id_materia INT,
    id_maestro INT,
    FOREIGN KEY (id_grupo) REFERENCES grupo(id_grupo),
    FOREIGN KEY (id_materia) REFERENCES materia(id_materia),
    FOREIGN KEY (id_maestro) REFERENCES maestro(id_maestro)
);
INSERT INTO grupo (cantidad_alumnos, grupo, asignatura, aula, horario) VALUES
(30, 'Grupo A', 'Matemáticas', 'Aula 101', '08:00-09:00'),
(25, 'Grupo B', 'Ciencias', 'Aula 102', '09:00-10:00'),
(28, 'Grupo C', 'Historia', 'Aula 103', '10:00-11:00'),
(32, 'Grupo D', 'Geografía', 'Aula 104', '11:00-12:00'),
(27, 'Grupo E', 'Literatura', 'Aula 105', '12:00-13:00'),
(29, 'Grupo F', 'Biología', 'Aula 106', '13:00-14:00'),
(31, 'Grupo G', 'Química', 'Aula 107', '14:00-15:00'),
(26, 'Grupo H', 'Física', 'Aula 108', '15:00-16:00'),
(30, 'Grupo I', 'Educación Física', 'Aula 109', '16:00-17:00'),
(25, 'Grupo J', 'Arte', 'Aula 110', '17:00-18:00'),
(28, 'Grupo K', 'Música', 'Aula 111', '08:00-09:00'),
(32, 'Grupo L', 'Informática', 'Aula 112', '09:00-10:00'),
(27, 'Grupo M', 'Economía', 'Aula 113', '10:00-11:00'),
(29, 'Grupo N', 'Psicología', 'Aula 114', '11:00-12:00'),
(31, 'Grupo O', 'Filosofía', 'Aula 115', '12:00-13:00');
INSERT INTO maestro (nombre, años_experiencia, especialidad, telefono, direccion) VALUES
('Juan Pérez', 10, 'Cardiología', '1234567890', 'Calle Falsa 123, Ciudad Ficticia'),
('Ana López', 8, 'Pediatría', '2345678901', 'Avenida Siempre Viva 742, Ciudad Ficticia'),
('Pedro García', 15, 'Dermatología', '3456789012', 'Boulevard de los Sueños Rotos 101, Ciudad Ficticia'),
('María Rodríguez', 12, 'Neurología', '4567890123', 'Calle de la Ilusión 999, Ciudad Ficticia'),
('Luis Hernández', 5, 'Ginecología', '5678901234', 'Calle Esperanza 333, Ciudad Ficticia'),
('Sofía Martínez', 7, 'Oncología', '6789012345', 'Avenida del Sol 456, Ciudad Ficticia'),
('Carlos González', 9, 'Ortopedia', '7890123456', 'Calle de la Paz 789, Ciudad Ficticia'),
('Valeria Sánchez', 11, 'Psiquiatría', '8901234567', 'Avenida Libertad 101, Ciudad Ficticia'),
('Andrés Flores', 6, 'Oftalmología', '9012345678', 'Calle Victoria 202, Ciudad Ficticia'),
('Laura Ruiz', 14, 'Gastroenterología', '0123456789', 'Boulevard Triunfo 303, Ciudad Ficticia'),
('Miguel Torres', 3, 'Urología', '1234509876', 'Calle Progreso 404, Ciudad Ficticia'),
('Lucía Jiménez', 13, 'Endocrinología', '2345610987', 'Avenida Central 505, Ciudad Ficticia'),
('Diego Ramírez', 4, 'Reumatología', '3456721098', 'Calle del Futuro 606, Ciudad Ficticia'),
('Elena Ortiz', 2, 'Neumología', '4567832109', 'Boulevard Esperanza 707, Ciudad Ficticia'),
('Roberto Silva', 16, 'Hematología', '5678943210', 'Calle de los Sueños 808, Ciudad Ficticia');
INSERT INTO materia (nombre, id_grupo, id_maestro, aula, horario) VALUES
('Matemáticas', 1, 1, 'Aula 101', '08:00-09:00'),
('Ciencias', 2, 2, 'Aula 102', '09:00-10:00'),
('Historia', 3, 3, 'Aula 103', '10:00-11:00'),
('Geografía', 4, 4, 'Aula 104', '11:00-12:00'),
('Literatura', 5, 5, 'Aula 105', '12:00-13:00'),
('Biología', 6, 6, 'Aula 106', '13:00-14:00'),
('Química', 7, 7, 'Aula 107', '14:00-15:00'),
('Física', 8, 8, 'Aula 108', '15:00-16:00'),
('Educación Física', 9, 9, 'Aula 109', '16:00-17:00'),
('Arte', 10, 10, 'Aula 110', '17:00-18:00'),
('Música', 11, 11, 'Aula 111', '08:00-09:00'),
('Informática', 12, 12, 'Aula 112', '09:00-10:00'),
('Economía', 13, 13, 'Aula 113', '10:00-11:00'),
('Psicología', 14, 14, 'Aula 114', '11:00-12:00'),
('Filosofía', 15, 15, 'Aula 115', '12:00-13:00');
INSERT INTO estudiante (nombre, carrera, edad, telefono, direccion, correo, id_grupo, id_materia, id_maestro) VALUES
('Juan Pérez', 'Ingeniería', 20, '1234567890', 'Calle Falsa 123, Ciudad Ficticia', 'juan.perez@example.com', 1, 1, 1),
('Ana López', 'Medicina', 22, '2345678901', 'Avenida Siempre Viva 742, Ciudad Ficticia', 'ana.lopez@example.com', 2, 2, 2),
('Pedro García', 'Derecho', 21, '3456789012', 'Boulevard de los Sueños Rotos 101, Ciudad Ficticia', 'pedro.garcia@example.com', 3, 3, 3),
('Roberto Silva', 'Arquitectura', 23, '4567890123', 'Calle de la Ilusión 999, Ciudad Ficticia', 'maria.rodriguez@example.com', 4, 4, 4),
('Luis Hernández', 'Economía', 19, '5678901234', 'Calle Esperanza 333, Ciudad Ficticia', 'luis.hernandez@example.com', 5, 5, 5),
('Sofía Martínez', 'Psicología', 24, '6789012345', 'Avenida del Sol 456, Ciudad Ficticia', 'sofia.martinez@example.com', 6, 6, 6),
('Carlos González', 'Sociología', 20, '7890123456', 'Calle de la Paz 789, Ciudad Ficticia', 'carlos.gonzalez@example.com', 7, 7, 7),
('Valeria Sánchez', 'Filosofía', 22, '8901234567', 'Avenida Libertad 101, Ciudad Ficticia', 'valeria.sanchez@example.com', 8, 8, 8),
('Andrés Flores', 'Matemáticas', 21, '9012345678', 'Calle Victoria 202, Ciudad Ficticia', 'andres.flores@example.com', 9, 9, 9),
('Laura Ruiz', 'Biología', 23, '0123456789', 'Boulevard Triunfo 303, Ciudad Ficticia', 'laura.ruiz@example.com', 10, 10, 10),
('Miguel Torres', 'Química', 20, '1234509876', 'Calle Progreso 404, Ciudad Ficticia', 'miguel.torres@example.com', 11, 11, 11),
('Lucía Jiménez', 'Física', 22, '2345610987', 'Avenida Central 505, Ciudad Ficticia', 'lucia.jimenez@example.com', 12, 12, 12),
('Ana López', 'Ingeniería', 21, '3456721098', 'Calle del Futuro 606, Ciudad Ficticia', 'diego.ramirez@example.com', 13, 13, 13),
('Elena Ortiz', 'Medicina', 24, '4567832109', 'Boulevard Esperanza 707, Ciudad Ficticia', 'elena.ortiz@example.com', 14, 14, 14),
('Roberto Silva', 'Derecho', 19, '5678943210', 'Calle de los Sueños 808, Ciudad Ficticia', 'roberto.silva@example.com', 15, 15, 15);


---------------------------------------------------------------------------------------------------------------------------------------

--Tienda departamental
DROP DATABASE IF EXISTS Tienda_departamental;
create database Tienda_departamental;
USE Tienda_departamental;

create table cliente(
id_cliente int primary key auto_increment,
clave_cliente varchar(50) not null,
nombre varchar(100),
telefono varchar(15),
direccion text
);
create table Departamento(
id_departamento int primary key auto_increment,
clave_departamental varchar(50),
descripcion text
);
create table Vendedor(
id_vendedor int primary key auto_increment,
clave_vendedor varchar(100) not null,
nombre varchar(100),
rfc varchar(30) not null
);
create table proveedor(
id_provedor int primary key auto_increment,
nombre varchar(100),
nombre_empresa varchar(100),
telefono varchar(15),
direccion text
);
create table Marca(
id_marca int primary key auto_increment,
nombre_marca varchar(50),
descripcion text
);
create table Articulo(
id_articulo int primary key auto_increment,
nombre text,
precio decimal(10,2),
existentes int(15),
id_departamento int(15),
id_marca int(15),
FOREIGN KEY (id_departamento) REFERENCES Departamento(id_departamento),
FOREIGN KEY (id_marca) REFERENCES Marca(id_marca)
);
create table Compras(
id_compras int primary key auto_increment,
id_articulo int not null,
num_compras int(15),
fecha_compra date,
FOREIGN KEY (id_articulo) REFERENCES Articulo(id_articulo)
);
CREATE TABLE ventas (
    id_ventas INT PRIMARY KEY AUTO_INCREMENT,
    id_articulo INT,
    cantidad_ventas INT,
    id_cliente INT,
    fecha_producto DATE,
	FOREIGN KEY (id_articulo) REFERENCES Articulo(id_articulo),
    FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente)
);
INSERT INTO cliente (clave_cliente, nombre, telefono, direccion) VALUES
('C001', 'Juan Pérez', '1234567890', 'Calle Falsa 123, Ciudad Ficticia'),
('C002', 'Ana López', '2345678901', 'Avenida Siempre Viva 742, Ciudad Ficticia'),
('C003', 'Roberto Silva', '3456789012', 'Boulevard de los Sueños Rotos 101, Ciudad Ficticia'),
('C004', 'María Rodríguez', '4567890123', 'Calle de la Ilusión 999, Ciudad Ficticia'),
('C005', 'Luis Hernández', '5678901234', 'Calle Esperanza 333, Ciudad Ficticia'),
('C006', 'Sofía Martínez', '6789012345', 'Avenida del Sol 456, Ciudad Ficticia'),
('C007', 'Carlos González', '7890123456', 'Calle de la Paz 789, Ciudad Ficticia'),
('C008', 'Valeria Sánchez', '8901234567', 'Avenida Libertad 101, Ciudad Ficticia'),
('C009', 'Andrés Flores', '9012345678', 'Calle Victoria 202, Ciudad Ficticia'),
('C010', 'Laura Ruiz', '0123456789', 'Boulevard Triunfo 303, Ciudad Ficticia'),
('C011', 'Miguel Torres', '1234509876', 'Calle Progreso 404, Ciudad Ficticia'),
('C012', 'Lucía Jiménez', '2345610987', 'Avenida Central 505, Ciudad Ficticia'),
('C013', 'Diego Ramírez', '3456721098', 'Calle del Futuro 606, Ciudad Ficticia'),
('C014', 'ESofía Martínez', '4567832109', 'Boulevard Esperanza 707, Ciudad Ficticia'),
('C015', 'Roberto Silva', '5678943210', 'Calle de los Sueños 808, Ciudad Ficticia');
INSERT INTO Departamento (clave_departamental, descripcion) VALUES
('D001', 'Departamento de Ventas'),
('D002', 'Departamento de Marketing'),
('D003', 'Departamento de Recursos Humanos'),
('D004', 'Departamento de Finanzas'),
('D005', 'Departamento de Tecnología'),
('D006', 'Departamento de Producción'),
('D007', 'Departamento de Logística'),
('D008', 'Departamento de Atención al Cliente'),
('D009', 'Departamento de Investigación y Desarrollo'),
('D010', 'Departamento de Compras'),
('D011', 'Departamento de Calidad'),
('D012', 'Departamento de Mantenimiento'),
('D013', 'Departamento de Legal'),
('D014', 'Departamento de Comunicación'),
('D015', 'Departamento de Innovación');
INSERT INTO Vendedor (clave_vendedor, nombre, rfc) VALUES
('V001', 'Juan Pérez', 'JUAP123456ABC'),
('V002', 'Ana López', 'ANAL234567BCD'),
('V003', 'Pedro García', 'PEDG345678CDE'),
('V004', 'María Rodríguez', 'MARR456789DEF'),
('V005', 'Luis Hernández', 'LUIS567890EFG'),
('V006', 'Sofía Martínez', 'SOFM678901FGH'),
('V007', 'Carlos González', 'CARG789012GHI'),
('V008', 'Juan Pérez', 'JUAP890123HIJ'),
('V009', 'Laura Ruiz', 'LAUR012345JKL'),
('V010', 'Miguel Torres', 'MIGT123450KLM'),
('V011', 'Lucía Jiménez', 'LUCI234561LMN'),
('V012', 'Diego Ramírez', 'DIER345672MNO'),
('V013', 'Elena Ortiz', 'ELEO456783NOP'),
('V014', 'Ana López', 'ANAL567894OPQ'),
('V015', 'Roberto Silva', 'ROBS678905PQR');
INSERT INTO proveedor (nombre, nombre_empresa, telefono, direccion) VALUES
('Juan Pérez', 'Empresa A', '1234567890', 'Calle Falsa 123, Ciudad Ficticia'),
('Ana López', 'Empresa B', '2345678901', 'Avenida Siempre Viva 742, Ciudad Ficticia'),
('Pedro García', 'Empresa C', '3456789012', 'Boulevard de los Sueños Rotos 101, Ciudad Ficticia'),
('María Rodríguez', 'Empresa D', '4567890123', 'Calle de la Ilusión 999, Ciudad Ficticia'),
('Luis Hernández', 'Empresa E', '5678901234', 'Calle Esperanza 333, Ciudad Ficticia'),
('Sofía Martínez', 'Empresa F', '6789012345', 'Avenida del Sol 456, Ciudad Ficticia'),
('Carlos González', 'Empresa G', '7890123456', 'Calle de la Paz 789, Ciudad Ficticia'),
('Valeria Sánchez', 'Empresa H', '8901234567', 'Avenida Libertad 101, Ciudad Ficticia'),
('Andrés Flores', 'Empresa I', '9012345678', 'Calle Victoria 202, Ciudad Ficticia'),
('Laura Ruiz', 'Empresa J', '0123456789', 'Boulevard Triunfo 303, Ciudad Ficticia'),
('Miguel Torres', 'Empresa K', '1234509876', 'Calle Progreso 404, Ciudad Ficticia'),
('Lucía Jiménez', 'Empresa L', '2345610987', 'Avenida Central 505, Ciudad Ficticia'),
('Diego Ramírez', 'Empresa M', '3456721098', 'Calle del Futuro 606, Ciudad Ficticia'),
('Elena Ortiz', 'Empresa N', '4567832109', 'Boulevard Esperanza 707, Ciudad Ficticia'),
('Roberto Silva', 'Empresa O', '5678943210', 'Calle de los Sueños 808, Ciudad Ficticia');
INSERT INTO Marca (nombre_marca, descripcion) VALUES
('Marca A', 'Descripción de la Marca A'),
('Marca B', 'Descripción de la Marca B'),
('Marca C', 'Descripción de la Marca C'),
('Marca D', 'Descripción de la Marca D'),
('Marca E', 'Descripción de la Marca E'),
('Marca F', 'Descripción de la Marca F'),
('Marca G', 'Descripción de la Marca G'),
('Marca H', 'Descripción de la Marca H'),
('Marca I', 'Descripción de la Marca I'),
('Marca J', 'Descripción de la Marca J'),
('Marca K', 'Descripción de la Marca K'),
('Marca L', 'Descripción de la Marca L'),
('Marca M', 'Descripción de la Marca M'),
('Marca N', 'Descripción de la Marca N'),
('Marca O', 'Descripción de la Marca O');
INSERT INTO Articulo (nombre, precio, existentes, id_departamento, id_marca) VALUES
('Producto A', 50.75, 20, 1, 1),
('Producto B', 35.50, 15, 2, 2),
('Producto C', 60.00, 30, 3, 3),
('Producto D', 22.25, 25, 4, 4),
('Producto E', 45.40, 10, 5, 5),
('Producto F', 18.60, 5, 6, 6),
('Producto G', 30.00, 35, 7, 7),
('Producto H', 40.75, 40, 8, 8),
('Producto I', 29.90, 50, 9, 9),
('Producto J', 33.60, 12, 10, 10),
('Producto K', 55.50, 8, 11, 11),
('Producto L', 37.25, 28, 12, 12),
('Producto M', 49.80, 22, 13, 13),
('Producto N', 24.75, 16, 14, 14),
('Producto O', 43.45, 18, 15, 15);
INSERT INTO Compras (id_articulo, num_compras, fecha_compra) VALUES
(1, 10, '2025-01-10'),
(2, 5, '2025-01-15'),
(3, 8, '2025-01-20'),
(4, 12, '2025-01-25'),
(5, 6, '2025-01-30'),
(6, 9, '2025-02-05'),
(7, 11, '2025-02-10'),
(8, 4, '2025-02-15'),
(9, 7, '2025-02-20'),
(10, 3, '2025-02-25'),
(11, 14, '2025-03-01'),
(12, 2, '2025-03-05'),
(13, 13, '2025-03-10'),
(14, 1, '2025-03-15'),
(15, 15, '2025-03-20');
INSERT INTO ventas (id_articulo, cantidad_ventas, id_cliente, fecha_producto) VALUES
(1, 5, 1, '2025-01-10'),
(2, 3, 2, '2025-01-15'),
(3, 7, 3, '2025-01-20'),
(4, 2, 4, '2025-01-25'),
(5, 6, 5, '2025-01-30'),
(6, 4, 6, '2025-02-05'),
(7, 8, 7, '2025-02-10'),
(8, 1, 8, '2025-02-15'),
(9, 9, 9, '2025-02-20'),
(10, 3, 10, '2025-02-25'),
(11, 5, 11, '2025-03-01'),
(12, 2, 12, '2025-03-05'),
(13, 4, 13, '2025-03-10'),
(14, 6, 14, '2025-03-15'),
(15, 7, 15, '2025-03-20');
