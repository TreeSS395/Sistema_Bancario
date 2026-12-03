CREATE DATABASE Sistema_Bancario;

USE Sistema_Bancario;

-- Creación de tablas para el sistema.
CREATE TABLE Usuarios (
    ID_U INT AUTO_INCREMENT PRIMARY KEY,
    Nombre VARCHAR(50) NOT NULL,
    Correo_Electronico VARCHAR(100) NOT NULL UNIQUE,
    Numero_Telefonico VARCHAR(15),
	Contraseña VARCHAR(255) NOT NULL,
    Fecha_Registro DATETIME DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE Cuentas (
    ID_Cuenta INT AUTO_INCREMENT PRIMARY KEY,
    ID_U INT NOT NULL,
    No_Cuenta CHAR(16) NOT NULL UNIQUE,
    Saldo DECIMAL(14,2) NOT NULL DEFAULT 0.00,
	FOREIGN KEY (ID_U)
	REFERENCES Usuarios(ID_U)
);

CREATE TABLE Codigo_Admin (
    ID_AC INT AUTO_INCREMENT PRIMARY KEY,
    CODE VARCHAR(10) NOT NULL UNIQUE
);

CREATE TABLE Administradores (
    ID_A INT AUTO_INCREMENT PRIMARY KEY,
    ID_U INT NOT NULL,
    ID_AC INT NOT NULL,
    FOREIGN KEY (ID_U)REFERENCES Usuarios(ID_U),
    FOREIGN KEY (ID_AC) REFERENCES Codigo_Admin(ID_AC)
);

CREATE TABLE Movimientos (
    ID_M INT AUTO_INCREMENT PRIMARY KEY,
    Cuenta_Origen INT NULL,
    Cuenta_Destino INT NULL,
    Tipo_Movimiento ENUM('Deposito', 'Retiro', 'Transferencia') NOT NULL,
    Monto DECIMAL(14,2) NOT NULL,
    Fecha_Movimiento DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (Cuenta_Origen) REFERENCES Cuentas(ID_Cuenta),
    FOREIGN KEY (Cuenta_Destino) REFERENCES Cuentas(ID_Cuenta)
);


-- Implementacion de los campos de las tablas 
INSERT INTO Codigo_Admin(CODE)
VALUES ('67'), ('69');

INSERT INTO Usuarios(Nombre, Correo_Electronico, Numero_Telefonico, Contraseña)
VALUES('chema', 'chema@example.com', '4490987866', '4490987866'),
	('pedro', 'pedro@example.com', '4491112233', '4491112233'),
    ('luis', 'luis@example.com', '4492223344', '4492223344');

INSERT INTO Cuentas(ID_U, No_Cuenta, Saldo)
VALUES(1, '1000000000000001', 1000.00), (2, '1000000000000002', 1500.00);

INSERT INTO Administradores(ID_U, ID_AC)
VALUES (1, 1), (2, 2);

INSERT INTO Movimientos(Cuenta_Origen, Cuenta_Destino, Tipo_Movimiento, Monto)
VALUES (1, 2, 'Transferencia', 250.00);

-- Inner Join para obtener los movimientos con la información de los usuarios.
SELECT
    M.ID_M AS Folio,
    UO.Nombre AS Remitente,
    UD.Nombre AS Destinatario,
    CO.No_Cuenta AS Cuenta_Origen,
    CD.No_Cuenta AS Cuenta_Destino,
    M.Tipo_Movimiento,
    M.Monto,
    M.Fecha_Movimiento
FROM Movimientos M
INNER JOIN Cuentas CO
    ON M.Cuenta_Origen = CO.ID_Cuenta
INNER JOIN Cuentas CD
    ON M.Cuenta_Destino = CD.ID_Cuenta
INNER JOIN Usuarios UO
    ON CO.ID_U = UO.ID_U
INNER JOIN Usuarios UD
    ON CD.ID_U = UD.ID_U;

-- Ejemplo de la eliminacion de las cuentas de los usaurios que no tienen saldo en ellas.
DELETE FROM Cuentas WHERE Saldo = 0;

-- Ejemplo de actualizacion de un dato al azar de un usuario.
UPDATE Usuarios 
SET Contraseña = 'JulianRoblotsUwU' 
WHERE ID_U = 1;
