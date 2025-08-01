CREATE OR REPLACE VIEW vista_reservas_detalle AS
SELECT 
    r.id_reserva,
    CONCAT(c.nombre, ' ', c.apellido) AS cliente,
    s.nombre AS sede,
    r.fecha,
    r.hora,
    r.estado,
    r.monto,
    mp.descripcion AS metodo_pago,
    ca.descripcion AS cancha
FROM Reserva r
JOIN Cliente c ON r.id_cliente = c.id_cliente
JOIN Sede s ON r.id_sede = s.id_sede
JOIN MetodoPago mp ON r.id_metodopago = mp.id_metodopago
JOIN Cancha ca ON r.id_cancha = ca.id_cancha;

CREATE OR REPLACE VIEW vista_clientes_reservas AS
SELECT 
    c.id_cliente,
    CONCAT(c.nombre, ' ', c.apellido) AS cliente,
    COUNT(r.id_reserva) AS cantidad_reservas
FROM Cliente c
LEFT JOIN Reserva r ON c.id_cliente = r.id_cliente
GROUP BY c.id_cliente;

CREATE OR REPLACE VIEW vista_reservas_mensuales AS
SELECT 
    MONTH(fecha) AS mes,
    COUNT(*) AS cantidad_reservas
FROM Reserva
WHERE estado NOT IN ('Cancelada', 'Ausente')
GROUP BY MONTH(fecha);

CREATE OR REPLACE VIEW vista_ingresos_por_sede AS
SELECT 
    s.nombre AS sede,
    SUM(r.monto) AS total_facturado
FROM Reserva r
JOIN Sede s ON r.id_sede = s.id_sede
WHERE r.estado IN ('Confirmada', 'Finalizada')
GROUP BY s.id_sede;

CREATE OR REPLACE VIEW vista_clientes_frecuentes AS
SELECT 
    c.id_cliente,
    CONCAT(c.nombre, ' ', c.apellido) AS cliente,
    COUNT(r.id_reserva) AS reservas_confirmadas
FROM Cliente c
JOIN Reserva r ON c.id_cliente = r.id_cliente
WHERE r.estado = 'Confirmada'
GROUP BY c.id_cliente
HAVING reservas_confirmadas >= 3;

DELIMITER $$
CREATE FUNCTION TotalGastadoPorCliente(cliente_id INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE total DECIMAL(10,2);
    SELECT SUM(monto)
    INTO total
    FROM Reserva
    WHERE id_cliente = cliente_id AND estado IN ('Confirmada', 'Finalizada');
    RETURN IFNULL(total, 0);
END$$
DELIMITER ;

DELIMITER $$
CREATE FUNCTION EstaCanchaOcupada(cancha_id INT, fecha_val DATE, hora_val TIME)
RETURNS BOOLEAN
DETERMINISTIC
BEGIN
    DECLARE existe INT;
    SELECT COUNT(*) INTO existe
    FROM Reserva
    WHERE id_cancha = cancha_id AND fecha = fecha_val AND hora = hora_val
    AND estado IN ('Confirmada', 'En espera');
    RETURN existe > 0;
END$$
DELIMITER ;

DELIMITER $$
CREATE FUNCTION EsClienteFrecuente(cliente_id INT)
RETURNS BOOLEAN
DETERMINISTIC
BEGIN
    DECLARE cantidad INT;
    SELECT COUNT(*) INTO cantidad
    FROM Reserva
    WHERE id_cliente = cliente_id AND estado = 'Confirmada';
    RETURN cantidad >= 3;
END$$
DELIMITER ;

DELIMITER $$
CREATE PROCEDURE AgregarReserva(
    IN p_id_cliente INT,
    IN p_id_cancha INT,
    IN p_id_metodopago INT,
    IN p_id_sede INT,
    IN p_fecha DATE,
    IN p_hora TIME,
    IN p_monto DECIMAL(10,2)
)
BEGIN
    IF EstaCanchaOcupada(p_id_cancha, p_fecha, p_hora) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La cancha ya está ocupada en ese horario.';
    ELSE
        INSERT INTO Reserva (id_cliente, id_cancha, id_metodopago, id_sede, fecha, hora, estado, monto)
        VALUES (p_id_cliente, p_id_cancha, p_id_metodopago, p_id_sede, p_fecha, p_hora, 'En espera', p_monto);
    END IF;
END$$
DELIMITER ;

DELIMITER $$
CREATE PROCEDURE HistorialReservasCliente(IN p_id_cliente INT)
BEGIN
    SELECT r.id_reserva, r.fecha, r.hora, r.estado, r.monto, s.nombre AS sede
    FROM Reserva r
    JOIN Sede s ON r.id_sede = s.id_sede
    WHERE r.id_cliente = p_id_cliente
    ORDER BY r.fecha DESC;
END$$
DELIMITER ;

DELIMITER $$
CREATE PROCEDURE CancelarReservasPasadas()
BEGIN
    UPDATE Reserva
    SET estado = 'Cancelada'
    WHERE fecha < CURDATE() AND estado = 'En espera';
END$$
DELIMITER ;

DELIMITER $$
CREATE TRIGGER before_insert_reserva
BEFORE INSERT ON Reserva
FOR EACH ROW
BEGIN
    IF NEW.estado IS NULL THEN
        SET NEW.estado = 'En espera';
    END IF;
END$$
DELIMITER ;

DELIMITER //
CREATE TRIGGER after_delete_reserva
AFTER DELETE ON Reserva
FOR EACH ROW
BEGIN
    DECLARE msg VARCHAR(100);
    SET msg = CONCAT('Se eliminó la reserva ID: ', OLD.id_reserva);
    
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = msg;
END //
DELIMITER ;











