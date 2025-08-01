CREATE DATABASE IF NOT EXISTS ful5_final;
USE ful5_final;

CREATE TABLE ClienteTipo (
    id_tipo INT PRIMARY KEY AUTO_INCREMENT,
    descripcion VARCHAR(50) NOT NULL
);
CREATE TABLE Cliente (
    id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    telefono VARCHAR(20) NOT NULL,
    id_tipo INT,
    FOREIGN KEY (id_tipo) REFERENCES ClienteTipo(id_tipo)
);

CREATE TABLE Sede (
    id_sede INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    direccion VARCHAR(150) NOT NULL
);

CREATE TABLE Cancha (
    id_cancha INT PRIMARY KEY AUTO_INCREMENT,
    cantidad_jugadores INT,
    descripcion VARCHAR(200),
    precio DECIMAL(10,2),
    id_sede INT,
    FOREIGN KEY (id_sede) REFERENCES Sede(id_sede)
);

CREATE TABLE MetodoPago (
    id_metodopago INT PRIMARY KEY AUTO_INCREMENT,
    descripcion VARCHAR(100) NOT NULL
);

CREATE TABLE Reserva (
    id_reserva INT PRIMARY KEY AUTO_INCREMENT,
    id_cliente INT,
    id_cancha INT,
    id_metodopago INT,
    id_sede INT,
    fecha DATE,
    hora TIME,
    estado VARCHAR(40),
    monto DECIMAL(10,2),
    FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente),
    FOREIGN KEY (id_cancha) REFERENCES Cancha(id_cancha),
    FOREIGN KEY (id_metodopago) REFERENCES MetodoPago(id_metodopago),
    FOREIGN KEY (id_sede) REFERENCES Sede(id_sede)
);

CREATE TABLE RolEmpleado (
    id_rol INT PRIMARY KEY AUTO_INCREMENT,
    descripcion VARCHAR(50)
);
CREATE TABLE Empleado (
    id_empleado INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100),
    apellido VARCHAR(100),
    id_rol INT,
    id_sede INT,
    FOREIGN KEY (id_rol) REFERENCES RolEmpleado(id_rol),
    FOREIGN KEY (id_sede) REFERENCES Sede(id_sede)
);

CREATE TABLE Turno (
    id_turno INT PRIMARY KEY AUTO_INCREMENT,
    id_empleado INT,
    fecha DATE,
    hora_inicio TIME,
    hora_fin TIME,
    FOREIGN KEY (id_empleado) REFERENCES Empleado(id_empleado)
);

CREATE TABLE Factura (
    id_factura INT PRIMARY KEY AUTO_INCREMENT,
    id_cliente INT,
    fecha DATE,
    total DECIMAL(10,2),
    FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente)
);

CREATE TABLE DetalleFactura (
    id_detalle INT PRIMARY KEY AUTO_INCREMENT,
    id_factura INT,
    id_reserva INT,
    subtotal DECIMAL(10,2),
    FOREIGN KEY (id_factura) REFERENCES Factura(id_factura),
    FOREIGN KEY (id_reserva) REFERENCES Reserva(id_reserva)
);

CREATE TABLE Promocion (
    id_promocion INT PRIMARY KEY AUTO_INCREMENT,
    descripcion VARCHAR(200),
    descuento_porcentaje INT,
    fecha_inicio DATE,
    fecha_fin DATE
);

ALTER TABLE Reserva ADD COLUMN id_promocion INT;
ALTER TABLE Reserva ADD FOREIGN KEY (id_promocion) REFERENCES Promocion(id_promocion);


CREATE TABLE HistorialPrecios (
    id_historial INT PRIMARY KEY AUTO_INCREMENT,
    id_cancha INT,
    precio DECIMAL(10,2),
    fecha_inicio DATE,
    fecha_fin DATE,
    FOREIGN KEY (id_cancha) REFERENCES Cancha(id_cancha)
);

CREATE TABLE Notificacion (
    id_notificacion INT PRIMARY KEY AUTO_INCREMENT,
    id_cliente INT,
    mensaje TEXT,
    fecha_envio DATETIME,
    leido BOOLEAN,
    FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente)
);







