CREATE DATABASE IF NOT EXISTS alke_wallet_db;

use alke_wallet_db;

CREATE TABLE IF NOT EXISTS Usuario (
	user_id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    correo_electronico VARCHAR(100) NOT NULL UNIQUE,
    contrasena VARCHAR(255) NOT NULL,
    saldo INT DEFAULT 0
);

CREATE TABLE IF NOT EXISTS Transaccion (
	transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    sender_user_id INT NOT NULL,
    receiver_user_id INT NOT NULL,
    importe INT NOT NULL,
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (sender_user_id) REFERENCES Usuario(user_id) ON DELETE CASCADE,
    FOREIGN KEY (receiver_user_id) REFERENCES Usuario(user_id) ON DELETE CASCADE,
    CHECK (importe > 0),
    CHECK (sender_user_id != receiver_user_id)
);

CREATE TABLE IF NOT EXISTS Moneda (
	currency_id INT PRIMARY KEY AUTO_INCREMENT,
    currency_name VARCHAR(50) NOT NULL,
    currency_symbol VARCHAR(5) NOT NULL
);

-- Poblar tabla Usuario
INSERT INTO Usuario (nombre, correo_electronico, contrasena, saldo) VALUES
('Juan Pérez', 'juan.perez@email.com', '$2y$10$abcdefghijklmnopqrstuvwxyz123456', 15000),
('María García', 'maria.garcia@email.com', '$2y$10$bcdefghijklmnopqrstuvwxyz234567', 25000),
('Carlos López', 'carlos.lopez@email.com', '$2y$10$cdefghijklmnopqrstuvwxyz345678', 10000),
('Ana Martínez', 'ana.martinez@email.com', '$2y$10$defghijklmnopqrstuvwxyz456789', 30000),
('Pedro Rodríguez', 'pedro.rodriguez@email.com', '$2y$10$efghijklmnopqrstuvwxyz567890', 5000),
('Laura Fernández', 'laura.fernandez@email.com', '$2y$10$fghijklmnopqrstuvwxyz678901', 20000),
('Miguel Sánchez', 'miguel.sanchez@email.com', '$2y$10$ghijklmnopqrstuvwxyz789012', 18000),
('Sofia Torres', 'sofia.torres@email.com', '$2y$10$hijklmnopqrstuvwxyz890123', 12000),
('Diego Ramírez', 'diego.ramirez@email.com', '$2y$10$ijklmnopqrstuvwxyz901234', 22000),
('Carmen Flores', 'carmen.flores@email.com', '$2y$10$jklmnopqrstuvwxyz012345', 8000);

-- Poblar tabla Transaccion
INSERT INTO Transaccion (sender_user_id, receiver_user_id, importe, transaction_date) VALUES
(1, 2, 1500, '2026-01-15 10:30:00'),
(2, 3, 2000, '2026-01-16 14:45:00'),
(3, 1, 500, '2026-01-17 09:20:00'),
(4, 5, 3000, '2026-01-18 16:10:00'),
(5, 6, 1000, '2026-01-19 11:25:00'),
(6, 7, 2500, '2026-01-20 13:40:00'),
(7, 8, 1200, '2026-01-21 15:55:00'),
(8, 9, 800, '2026-01-22 10:15:00'),
(9, 10, 1800, '2026-01-23 12:30:00'),
(10, 1, 600, '2026-01-24 14:20:00'),
(1, 4, 2200, '2026-01-25 09:45:00'),
(2, 5, 1500, '2026-01-26 11:00:00'),
(3, 6, 3500, '2026-01-27 16:30:00'),
(4, 7, 900, '2026-01-28 10:50:00'),
(5, 8, 1700, '2026-01-29 13:15:00'),
(6, 9, 2100, '2026-01-30 15:40:00'),
(7, 10, 1300, '2026-01-31 09:25:00'),
(8, 1, 2800, '2026-02-01 11:35:00'),
(9, 2, 950, '2026-02-01 14:50:00'),
(10, 3, 1650, '2026-02-02 10:05:00');

-- Poblar tabla Moneda
INSERT INTO Moneda (currency_name, currency_symbol) VALUES
('Dólar Estadounidense', '$'),
('Euro', '€'),
('Peso Mexicano', 'MX$'),
('Libra Esterlina', '£'),
('Yen Japonés', '¥'),
('Peso Argentino', 'AR$'),
('Real Brasileño', 'R$'),
('Peso Colombiano', 'CO$'),
('Peso Chileno', 'CL$'),
('Sol Peruano', 'S/'),
('Dólar Canadiense', 'CA$'),
('Franco Suizo', 'CHF'),
('Yuan Chino', '¥'),
('Rupia India', '₹'),
('Won Surcoreano', '₩');

SHOW DATABASES;

SHOW TABLES;
DESCRIBE Moneda;
DESCRIBE Transaccion;
DESCRIBE Usuario;

SELECT * FROM Usuario;
SELECT * FROM Usuario u INNER JOIN Transaccion t ON u.user_id = t.sender_user_id;
SELECT 
    u.user_id,
    u.nombre,
    u.correo_electronico,
    (SELECT COUNT(*) 
     FROM Transaccion t 
     WHERE t.sender_user_id = u.user_id) AS total_transacciones_enviadas
FROM Usuario u
ORDER BY total_transacciones_enviadas DESC;