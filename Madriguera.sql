CREATE DATABASE madriguera;
CREATE USER 'madrigueraUser' identified BY 'juanma';
GRANT ALL PRIVILEGES ON madriguera.* TO madrigueraUser;

CREATE TABLE usuarios (
	id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
	nombre_completo VARCHAR (200),
	email VARCHAR (50),
	contrasena VARCHAR (20),
	activo boolean DEFAULT TRUE,
	rol VARCHAR (10),
	saldo_cuenta FLOAT,
	codigo_postal INT,
	direccion VARCHAR (200),
	fecha_nacimiento DATE
);

CREATE TABLE carritos (
	id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
	codigo_factura VARCHAR (100),
	id_usuario INT UNSIGNED,
	id_producto INT UNSIGNED,
	precio_total FLOAT,
	cantidad INT DEFAULT 0,
	fecha_venta date,
	enviado boolean,
	id_usuarios INT UNSIGNED,
	FOREIGN KEY (id_usuarios) REFERENCES usuarios (id)
);

CREATE TABLE tiendas (
	id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
	ciudad VARCHAR (50),
	codigo_postal INT,
	direccion VARCHAR (200),
	abierto_findes boolean DEFAULT TRUE,
	fecha_apertura date,
	superficie_m2 FLOAT
);

CREATE TABLE videojuegos (
	id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
	nombre VARCHAR (100),
	descripcion VARCHAR (500),
	precio FLOAT,
	stock INT DEFAULT 0,
	fecha_lanzamiento date,
	novedad boolean,
	imagen VARCHAR (400)
);


CREATE TABLE videojuegos_carritos (
	id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
	id_videojuegos INT UNSIGNED,
	FOREIGN KEY (id_videojuegos) REFERENCES videojuegos (id),
	id_carritos INT UNSIGNED,
	FOREIGN KEY (id_carritos) REFERENCES carritos (id)
);

CREATE TABLE tiendas_videojuegos (
	id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
	id_tiendas INT UNSIGNED,
	FOREIGN KEY (id_tiendas) REFERENCES tiendas (id),
	id_videojuegos INT UNSIGNED,
	FOREIGN KEY (id_videojuegos) REFERENCES videojuegos (id)
);

