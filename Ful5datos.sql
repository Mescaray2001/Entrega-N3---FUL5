INSERT INTO ClienteTipo (descripcion) VALUES
('Frecuente'),
('Esporádico'),
('Empresa');

INSERT INTO MetodoPago (descripcion) VALUES
('Efectivo'),
('Transferencia'),
('Tarjeta de crédito'),
('Billetera virtual');

INSERT INTO Sede (nombre, direccion) VALUES
('Sede 1', 'Calle 123, La Plata'),
('Sede 2', 'Av. 44 y 7, La Plata'),
('Sede 3', 'Diagonal 80 y 12, La Plata');

INSERT INTO RolEmpleado (descripcion) VALUES
('Recepcionista'),
('Encargado de turno'),
('Administrativo');

INSERT INTO Cliente (nombre, apellido, email, telefono, id_tipo) VALUES
('Juan', 'Pérez', 'juanp@gmail.com', '2214567890', 1),
('Lucía', 'Martínez', 'lucia@gmail.com', '2211122334', 2),
('Carlos', 'Gómez', 'carlos@hotmail.com', '2212233445', 1),
('Ana', 'Ruiz', 'ana@gmail.com', '2213344556', 3),
('Miguel', 'Sosa', 'miguel@yahoo.com', '2214455667', 2),
('Florencia', 'López', 'flo@gmail.com', '2215566778', 1),
('Mariano', 'Díaz', 'mariano@gmail.com', '2216677889', 1),
('Martina', 'Vega', 'martina@gmail.com', '2217788990', 2),
('Tomás', 'Acosta', 'tomas@gmail.com', '2218899001', 3),
('Carla', 'Mendez', 'carla@gmail.com', '2219900112', 1),
('Gonzalo', 'Rey', 'gonza@gmail.com', '2211112233', 1),
('Julia', 'Silva', 'julia@gmail.com', '2212223344', 2),
('Iván', 'Herrera', 'ivan@gmail.com', '2213334455', 2),
('Romina', 'Ibarra', 'romi@gmail.com', '2214445566', 3),
('Elías', 'Ortiz', 'elias@gmail.com', '2215556677', 1);

INSERT INTO Empleado (nombre, apellido, id_rol, id_sede) VALUES
('Laura', 'Sánchez', 1, 1),
('Pablo', 'Muñoz', 2, 1),
('Sofía', 'Torres', 1, 2),
('Nicolás', 'Figueroa', 3, 2),
('Camila', 'García', 2, 3),
('Emanuel', 'Rodríguez', 1, 3),
('Tamara', 'Luna', 3, 1),
('Santiago', 'Morales', 2, 2),
('Verónica', 'Navarro', 1, 3),
('Ramiro', 'Alonso', 2, 2);

INSERT INTO Cancha (cantidad_jugadores, descripcion, precio, id_sede) VALUES
(5, 'Techada con césped sintético', 18000, 1),
(7, 'A cielo abierto', 20000, 1),
(5, 'Cancha cubierta', 18500, 2),
(11, 'Cancha profesional', 30000, 2),
(5, 'Techada con iluminación LED', 19000, 3),
(7, 'Al aire libre', 20000, 3),
(6, 'Mixta (semitechada)', 19500, 1),
(5, 'Cubierta piso madera', 18000, 2),
(11, 'Estadio reducido', 28000, 3);

INSERT INTO Reserva (id_cliente, id_cancha, id_metodopago, id_sede, fecha, hora, estado, monto) VALUES
(1,1,1,1,'2025-07-12','18:00:00','Confirmada',18000),
(2,2,2,1,'2025-07-13','19:00:00','Confirmada',20000),
(3,3,3,2,'2025-07-14','20:00:00','En espera',18500),
(4,4,1,2,'2025-07-15','21:00:00','Cancelada',30000),
(5,5,4,3,'2025-07-16','18:30:00','Confirmada',19000),
(6,6,1,3,'2025-07-17','20:30:00','Finalizada',20000),
(7,1,2,1,'2025-07-18','22:00:00','Confirmada',18000),
(8,2,3,1,'2025-07-18','23:00:00','Ausente',20000),
(9,3,4,2,'2025-07-19','18:00:00','Confirmada',18500),
(10,4,1,2,'2025-07-20','19:00:00','Confirmada',30000),
(11,5,2,3,'2025-07-21','20:00:00','En espera',19000),
(12,6,3,3,'2025-07-22','21:00:00','Finalizada',20000),
(13,7,4,1,'2025-07-23','22:00:00','Confirmada',19500),
(14,8,1,2,'2025-07-24','23:00:00','Confirmada',18000),
(15,9,2,3,'2025-07-25','18:00:00','En espera',28000),
(1,2,3,1,'2025-07-26','19:00:00','Confirmada',20000),
(2,3,4,2,'2025-07-27','20:00:00','Confirmada',18500),
(3,4,1,2,'2025-07-28','21:00:00','En espera',30000),
(4,5,2,3,'2025-07-29','18:00:00','Finalizada',19000),
(5,6,3,3,'2025-07-30','20:00:00','Confirmada',20000),
(6,1,4,1,'2025-08-01','21:00:00','Confirmada',18000),
(7,2,1,1,'2025-08-02','22:00:00','Confirmada',20000),
(8,3,2,2,'2025-08-03','23:00:00','Confirmada',18500),
(9,4,3,2,'2025-08-04','18:00:00','Finalizada',30000),
(10,5,4,3,'2025-08-05','20:00:00','Confirmada',19000);

INSERT INTO Promocion (descripcion, descuento_porcentaje, fecha_inicio, fecha_fin) VALUES
('Promo Invierno', 10, '2025-06-01', '2025-08-31'),
('Promo Fin de Semana', 15, '2025-07-01', '2025-07-31'),
('Promo Amigos', 20, '2025-08-01', '2025-08-31'),
('Promo Empresa', 25, '2025-07-10', '2025-09-10'),
('Promo Flash', 5, '2025-07-15', '2025-07-20');

INSERT INTO Factura (id_cliente, fecha, total) VALUES
(1, '2025-07-12', 18000),
(2, '2025-07-13', 20000),
(3, '2025-07-14', 18500),
(4, '2025-07-15', 30000),
(5, '2025-07-16', 19000),
(6, '2025-07-17', 20000),
(7, '2025-07-18', 18000),
(8, '2025-07-19', 20000),
(9, '2025-07-20', 18500),
(10, '2025-07-21', 30000);

INSERT INTO DetalleFactura (id_factura, id_reserva, subtotal) VALUES
(1, 1, 18000),
(2, 2, 20000),
(3, 3, 18500),
(4, 4, 30000),
(5, 5, 19000),
(6, 6, 20000),
(7, 7, 18000),
(8, 8, 20000),
(9, 9, 18500),
(10, 10, 30000),
(1, 16, 20000),
(2, 17, 18500),
(3, 18, 30000),
(4, 19, 19000),
(5, 20, 20000),
(6, 21, 18000),
(7, 22, 20000),
(8, 23, 18500),
(9, 24, 30000),
(10, 25, 19000);

INSERT INTO Turno (id_empleado, fecha, hora_inicio, hora_fin) VALUES
(1, '2025-07-12', '08:00:00', '14:00:00'),
(2, '2025-07-12', '14:00:00', '20:00:00'),
(3, '2025-07-13', '08:00:00', '14:00:00'),
(4, '2025-07-13', '14:00:00', '20:00:00'),
(5, '2025-07-14', '08:00:00', '14:00:00'),
(6, '2025-07-14', '14:00:00', '20:00:00'),
(7, '2025-07-15', '08:00:00', '14:00:00'),
(8, '2025-07-15', '14:00:00', '20:00:00'),
(9, '2025-07-16', '08:00:00', '14:00:00'),
(10, '2025-07-16', '14:00:00', '20:00:00');

INSERT INTO HistorialPrecios (id_cancha, precio, fecha_inicio, fecha_fin) VALUES
(1, 17000, '2025-05-01', '2025-06-30'),
(2, 19000, '2025-05-01', '2025-06-30'),
(3, 18000, '2025-05-01', '2025-06-30'),
(4, 29000, '2025-05-01', '2025-06-30'),
(5, 18000, '2025-05-01', '2025-06-30'),
(6, 19000, '2025-05-01', '2025-06-30'),
(7, 18500, '2025-05-01', '2025-06-30'),
(8, 17000, '2025-05-01', '2025-06-30'),
(9, 27000, '2025-05-01', '2025-06-30'),
(1, 18000, '2025-07-01', NULL);

INSERT INTO Notificacion (id_cliente, mensaje, fecha_envio, leido) VALUES
(1, 'Su reserva fue confirmada', '2025-07-10 10:00:00', 1),
(2, 'Recuerde su turno mañana', '2025-07-11 12:00:00', 0),
(3, 'Pago recibido', '2025-07-12 09:30:00', 1),
(4, 'Su reserva fue cancelada', '2025-07-12 10:15:00', 1),
(5, 'Nueva promoción disponible', '2025-07-12 14:00:00', 0),
(6, 'Encuesta de satisfacción', '2025-07-13 16:00:00', 0),
(7, 'Confirmación de factura', '2025-07-13 17:30:00', 1),
(8, 'Su turno fue modificado', '2025-07-14 11:00:00', 1),
(9, 'Gracias por elegirnos', '2025-07-14 19:00:00', 0),
(10, 'Recordatorio de pago', '2025-07-15 08:00:00', 0);





