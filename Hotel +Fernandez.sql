CREATE SCHEMA Hotel;
USE Hotel;

CREATE TABLE huesped(
id_huesped INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
nombre VARCHAR(50) NOT NULL,
apellido VARCHAR(50) NOT NULL,
telefono VARCHAR(50),
email VARCHAR(50) NOT NULL,
nacionalidad VARCHAR(50),
pasaporte VARCHAR(50) NOT NULL
);
CREATE TABLE amenidad(
id_amenidad INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
nombre VARCHAR(50) NOT NULL,
descripcion  VARCHAR(50) NOT NULL
);
CREATE TABLE habitacion(
id_habitacion INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
id_amenidad INT NOT NULL,
numero INT NOT NULL,
piso INT NOT NULL,
capacidad INT NOT NULL,
tipo VARCHAR(50) NOT NULL,
precio_por_noche DECIMAL (10,2) NOT NULL,
FOREIGN KEY (id_amenidad) REFERENCES amenidad(id_amenidad)
);
CREATE TABLE regimen(
id_regimen INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
nombre VARCHAR(50) NOT NULL
);
CREATE TABLE reserva(
id_reserva INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
id_huesped INT NOT NULL,
id_habitacion INT NOT NULL,
id_regimen INT NOT NULL,
fecha_ingreso DATE NOT NULL,
fecha_egreso DATE NOT NULL,
numero_de_huespedes INT NOT NULL,
estado VARCHAR(50) NOT NULL,
FOREIGN KEY (id_huesped) REFERENCES huesped(id_huesped),
FOREIGN KEY (id_habitacion) REFERENCES habitacion(id_habitacion),
FOREIGN KEY (id_regimen) REFERENCES regimen(id_regimen)
);
CREATE TABLE pago(
id_pago INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
id_reserva INT NOT NULL,
metodo_de_pago VARCHAR(50) NOT NULL,
fecha_de_pago DATE NOT NULL,
monto DECIMAL (10,2) NOT NULL,
transaccion INT NOT NULL,
FOREIGN KEY (id_reserva) REFERENCES reserva(id_reserva)
);

