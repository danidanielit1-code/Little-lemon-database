USE LittleLemonDB;

-- 1. Llenar Clientes (Usando números simples para que no marque error)
INSERT IGNORE INTO Clientes (ClientesID, NombreCliente) VALUES
(1, 'Godfrey Je Vazhiny'),
(2, 'Ives Darm Jiangkou'),
(3, 'Stephi Bro Jacare'),
(4, 'Hervey Ga Torres'),
(5, 'Bennett P Changnyeong');

-- 2. Llenar Menu
INSERT IGNORE INTO Menu (PlatilloID, NombrePlatillo, Categoria, Precio) VALUES
(1, 'Greek salad', 'Italian', 99.07),
(2, 'Bean soup', 'Italian', 76.95),
(3, 'Pizza', 'Greek', 79.07),
(4, 'Carbonara', 'Italian', 89.12),
(5, 'Kabasa', 'Greek', 91.98);

-- 3. Llenar Pedidos 
INSERT IGNORE INTO Pedidos (PedidoID, FechaPedido, Cantidad, CostoTotal, Clientes_ClientesID, Menu_PlatilloID) VALUES
(20980, '2020-06-11', 3, 67.77, 1, 1),
(20981, '2019-10-20', 3, 35.44, 2, 2),
(20982, '2022-06-20', 2, 31.20, 3, 3),
(20983, '2022-04-14', 1, 61.49, 4, 4),
(20984, '2022-06-07', 2, 91.14, 5, 5);

-- 4. Llenar Reservas
INSERT IGNORE INTO Reservas (FechaReserva, NumeroMesa, Clientes_ClientesID) VALUES
('2026-10-10', 5, 1),
('2026-10-11', 3, 2),
('2026-10-12', 2, 3),
('2026-10-13', 4, 4);

-- ==========================================
-- PROCEDIMIENTOS ALMACENADOS (Stored Procedures)
-- ==========================================

DROP PROCEDURE IF EXISTS GetMaxQuantity;
DELIMITER //
CREATE PROCEDURE GetMaxQuantity()
BEGIN
    SELECT MAX(Cantidad) AS Max_Quantity_In_Order FROM Pedidos;
END //
DELIMITER ;

DROP PROCEDURE IF EXISTS ManageBooking;
DELIMITER //
CREATE PROCEDURE ManageBooking(IN fecha DATE, IN mesa INT)
BEGIN
    DECLARE v_status VARCHAR(50);
    SELECT IF(COUNT(*) > 0, CONCAT('La mesa ', mesa, ' ya está reservada.'), CONCAT('La mesa ', mesa, ' está disponible.'))
    INTO v_status
    FROM Reservas WHERE FechaReserva = fecha AND NumeroMesa = mesa;
    SELECT v_status AS BookingStatus;
END //
DELIMITER ;

DROP PROCEDURE IF EXISTS UpdateBooking;
DELIMITER //
CREATE PROCEDURE UpdateBooking(IN reserva_id INT, IN nueva_fecha DATE)
BEGIN
    UPDATE Reservas SET FechaReserva = nueva_fecha WHERE ReservasID = reserva_id;
    SELECT CONCAT('Reserva ', reserva_id, ' actualizada.') AS Confirmation;
END //
DELIMITER ;

DROP PROCEDURE IF EXISTS AddBooking;
DELIMITER //
CREATE PROCEDURE AddBooking(IN reserva_id INT, IN cliente_id INT, IN mesa INT, IN fecha DATE)
BEGIN
    INSERT INTO Reservas (ReservasID, FechaReserva, NumeroMesa, Clientes_ClientesID) 
    VALUES (reserva_id, fecha, mesa, cliente_id);
    SELECT 'Nueva reserva añadida.' AS Confirmation;
END //
DELIMITER ;

DROP PROCEDURE IF EXISTS CancelBooking;
DELIMITER //
CREATE PROCEDURE CancelBooking(IN reserva_id INT)
BEGIN
    DELETE FROM Reservas WHERE ReservasID = reserva_id;
    SELECT CONCAT('Reserva ', reserva_id, ' cancelada.') AS Confirmation;
END //
DELIMITER ;