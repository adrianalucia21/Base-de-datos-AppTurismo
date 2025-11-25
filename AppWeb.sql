/*crear la base de datos para la aplicación  */
CREATE DATABASE APP_WEB; 
USE APP_WEB; 

/*se crean las tablas que aun no requieren id de otras  */
CREATE TABLE  ATRACTIVOS (
id_atractivo INT primary key,
nombre_atractivo VARCHAR(30), 
descripcion_atractivo VARCHAR (250),
categoria_atractivo ENUM('Naturaleza', 'Cultural', 'Aventura', 'Gastronomia'),
ubicacion_atractivo TEXT
);

CREATE TABLE COMERCIO (
id_comercio INT primary key,
nombre_comercio VARCHAR (30),
tipo_comercio ENUM ('Tienda', 'Emprendimiento', 'Restaurante','Hotel', 'Turismo'),
tipo_servicio ENUM('Alquiler','Reserva','Atención presencial','Domicilios'),
descripcion_comercio TEXT,
direccion_comercio VARCHAR (20),
contacto_comercio INT,
estado_comercio ENUM('Activo', 'En pausa', 'Inactivo'),
fecha_registro Date
);

CREATE TABLE USUARIOS (
id_usuario INT PRIMARY KEY AUTO_INCREMENT,
nombre VARCHAR(50) NOT NULL,
email VARCHAR(100) UNIQUE NOT NULL,
contraseña VARCHAR(255) NOT NULL,
tipo_usuario ENUM('Cliente', 'Administrador') DEFAULT 'Cliente',
fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

/*se crea la tabla dependiente de las demas  */
CREATE TABLE RESERVAS (
id_reserva INT PRIMARY KEY AUTO_INCREMENT,
id_usuario INT,
id_atractivo INT,
id_comercio INT,
fecha_reserva DATE,
estado ENUM('Pendiente','Confirmada','Cancelada') DEFAULT 'Pendiente',
FOREIGN KEY (id_usuario) REFERENCES USUARIOS(id_usuario),
FOREIGN KEY (id_atractivo) REFERENCES ATRACTIVOS(id_atractivo),
FOREIGN KEY (id_comercio) REFERENCES COMERCIO(id_comercio)
);

/*Se crea una tabla de reseñas, para obtener estadisticas del impacto de la plataforma 
y los servicios */
CREATE TABLE RESENAS (
id_resena INT PRIMARY KEY AUTO_INCREMENT,
id_usuario INT NOT NULL,
id_atractivo INT,
id_comercio INT,
calificacion INT CHECK (calificacion BETWEEN 1 AND 5),
comentario TEXT,
fecha DATETIME DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY (id_usuario) REFERENCES USUARIOS(id_usuario),
FOREIGN KEY (id_atractivo) REFERENCES ATRACTIVOS(id_atractivo),
FOREIGN KEY (id_comercio) REFERENCES COMERCIO(id_comercio)
);

/*se crea una tabla independientes para la venta de productos/artesanias y tener 
organizacion entre ventas de productos y de servicios */
CREATE TABLE PRODUCTOS (
id_producto INT PRIMARY KEY AUTO_INCREMENT,
id_comercio INT NOT NULL,         
nombre_producto VARCHAR(100) NOT NULL,
descripcion TEXT,
precio DECIMAL(10,2) NOT NULL,
stock INT DEFAULT 1,          
estado ENUM('Activo', 'Agotado', 'Inactivo') DEFAULT 'Activo',
fecha_registro DATETIME DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY (id_comercio) REFERENCES COMERCIO(id_comercio)
);

CREATE TABLE COMPRAS (
id_compra INT PRIMARY KEY AUTO_INCREMENT,
id_usuario INT NOT NULL,           
id_producto INT NOT NULL,        
cantidad INT DEFAULT 1,
precio_total DECIMAL(10,2),     
fecha_compra DATETIME DEFAULT CURRENT_TIMESTAMP,
estado ENUM('Pendiente', 'Pagada', 'Cancelada') DEFAULT 'Pendiente',
FOREIGN KEY (id_usuario) REFERENCES USUARIOS(id_usuario),
FOREIGN KEY (id_producto) REFERENCES PRODUCTOS(id_producto)
);

/* Insertar registros a la DB*/
INSERT INTO USUARIOS (nombre, email, contraseña, tipo_usuario)
VALUES
('Laura Benavides', 'laubena@example.com', 'pass123', 'Cliente'),
('Daniel Granados', 'dgranados@example.com', 'pass123', 'Cliente'),
('Admin Turismo', 'admin@turismoboyaca.com', 'adminpass', 'Administrador'),
('María Gómez', 'maria.gomez@example.com', 'password123', 'Cliente'),
('Leonardo Torres', 'leonartorres@example.com', 'password123', 'Cliente'),
('managerTurismo', 'manager@turismoboyaca.com', 'adminpass', 'Administrador');

ALTER TABLE ATRACTIVOS
MODIFY COLUMN nombre_atractivo VARCHAR(100);

INSERT INTO ATRACTIVOS (id_atractivo, nombre_atractivo, descripcion_atractivo, categoria_atractivo, ubicacion_atractivo)
VALUES
(1, 'Alto Santa María', 'Mirador con monumento a la Virgen y vistas panorámicas del municipio.', 'Cultural', 'Santa María, Boyacá'),
(2, 'Embalse La Esmeralda', 'Muro de contención y paisaje rodeado de naturaleza.', 'Naturaleza', 'Santa María, Boyacá'),
(3, 'Pozo La Calavera', 'Pozo natural para nadar, muy visitado por turistas.', 'Aventura', 'Santa María, Boyacá'),
(4, 'Festival Gastronómico', 'Evento cultural y artesanal que reúne gastronomía, música y artesanías.', 'Cultural', 'Santa María, Boyacá'),
(5, 'Iglesia de Santa María', 'Iglesia colonial en el centro del municipio con arquitectura histórica.', 'Cultural', 'Plaza Principal, Santa María'),
(6, 'Sendero La Esmeralda', 'Caminata por el bosque y miradores naturales alrededor del embalse.', 'Naturaleza', 'Santa María, Boyacá'),
(7, 'Mirador de los Ocobos', 'Vista panorámica de los cultivos de café y paisajes rurales.', 'Naturaleza', 'Vereda Los Ocobos, Santa María');


INSERT INTO COMERCIO (id_comercio, nombre_comercio, tipo_comercio, tipo_servicio, descripcion_comercio, direccion_comercio, contacto_comercio, estado_comercio, fecha_registro)
VALUES
(4, 'Café Santa María de los Ocobos', 'Emprendimiento', 'Atención presencial', 'Café especial producido en la vereda Los Ocobos, reconocido por su calidad. Se ofrece en varias presentaciones.', 'Vereda Los Ocobos, Santa María', '323211184', 'Activo', CURRENT_TIMESTAMP),
(5, 'La Tienda de Artesanías Boyacenses', 'Tienda', 'Atención presencial', 'Venta de artesanías tradicionales, como mochilas Wayuu, sombreros vueltiaos y otros productos típicos de Boyacá.', 'Calle Principal, Santa María', '313421234', 'Activo', CURRENT_TIMESTAMP),
(6, 'Restaurante El Refugio del Campesino', 'Restaurante', 'Atención presencial', 'Comida típica boyacense como el mute, la arepa de choclo y el cuchuco de trigo. Ambiente rústico y familiar.', 'Calle 8 #4-18, Santa María', '315986543', 'Activo', CURRENT_TIMESTAMP);

INSERT INTO PRODUCTOS (id_comercio, nombre_producto, descripcion, precio, stock, estado, fecha_registro)
VALUES
(4, 'Café en grano Santa María', 'Café especial cultivado en Santa María de los Ocobos.', 25000.00, 100, 'Activo', CURRENT_TIMESTAMP),
(5, 'Panela tradicional Boyacá', 'Panela producida artesanalmente por productores locales de Santa María.', 12000.00, 50, 'Activo', CURRENT_TIMESTAMP);


INSERT INTO RESERVAS (id_usuario, id_atractivo, id_comercio, fecha_reserva, estado)
VALUES 
(1, 1, NULL, CURRENT_DATE, 'Confirmada'),
(2, 2, NULL, CURRENT_DATE, 'Pendiente');


INSERT INTO COMPRAS (id_usuario, id_producto, cantidad, precio_total, estado, fecha_compra)
VALUES
(1, 4, 2, 50000.00, 'Pagada', CURRENT_TIMESTAMP),
(2, 5, 3, 36000.00, 'Pendiente', CURRENT_TIMESTAMP);


DESCRIBE RESERVAS;
SELECT * FROM PRODUCTOS WHERE id_producto IN (4, 5);

