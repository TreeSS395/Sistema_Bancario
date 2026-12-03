CREATE DATABASE Sistema_Bancario;

USE Sistema_Bancario;

--Tabla creada para almacenar a cualquier cliente que se registren.

CREATE TABLE Usuarios(
	ID_U INT(5) AUTO_INCREMENT PRIMARY KEY,
    Nombre VARCHAR(30),
    No_Cuenta BIGINT(16) NOT NULL UNIQUE,
    Correo_Electronico VARCHAR(30),
    Numero_Telefonico BIGINT(10),
    Contraseña VARCHAR(20),
    Fecha_Registro DATETIME,
	Saldo DECIMAL(14, 2) NOT NULL UNIQUE);
    
-- 2.Tabla creada para almacenar todos los codigos reservados para administradores.

CREATE TABLE Codigo_Admin(
    ID_AC INT(5) AUTO_INCREMENT PRIMARY KEY,
    CODE VARCHAR(10) NOT NULL
);

--Tabla creada para almacenar a todos los administradores que se registren.
CREATE TABLE Administradores(
	ID_A INT(5) AUTO_INCREMENT PRIMARY KEY,
    ID_U INT,
	Nombre VARCHAR(30),
    Correo_Electronico VARCHAR(30),
    Contraseña BIGINT(20),
    Codigo_Admin BOOLEAN,
    Numero_Telefonico BIGINT(10),
	FOREIGN KEY (ID_U) REFERENCES Usuarios (ID_U));

--Tabla creada para almacenar a todos los registros de cualquier usuario.
CREATE TABLE Registros(
	ID_R INT(5) AUTO_INCREMENT PRIMARY KEY,
    ID_U INT,
    FOREIGN KEY (ID_U) REFERENCES Usuarios (ID_U));
    
--Tabla creada para almacenar a todos los movimientos que se lleguen a realizar y mantener o cuidar cualquier anomalia.
CREATE TABLE Movimientos(
	ID_M INT(5) AUTO_INCREMENT PRIMARY KEY,
    ID_U INT,
    Tipo_Movimiento VARCHAR(20),
    Fecha_Movimiento DATETIME,
    Saldo_Movimiento BIGINT(10),
    FOREIGN KEY (ID_U) REFERENCES Usuarios (ID_U));

--Implementacion de los codigos de admin.
INSERT INTO Codigo_Admin(ID_AC, CODE)
VALUES (NULL, '67'),(NULL, '69');

--Implementacion de los datos de las tabalas.

INSERT INTO Administradores(ID_A, ID_U, Nombre, Correo_Electronico, Contraseña, Codigo_Admin, Numero_Telefonico)
VALUES (NULL, 1, 'admin1', 'admin1@example.com', '4491234567', TRUE, 4491234567),
        (NULL, 2, 'admin2', 'admin2@example.com', '4491234568', TRUE, 4491234568);

INSERT INTO Usuarios(ID_U, Nombre, No_Cuenta, Correo_Electronico, Numero_Telefonico, Contraseña, Fecha_Registro, Saldo)
VALUES (NULL, 'chema', 1000000000000001, 'chema@example.com', 4490987866, '4490987866', NOW(), 1000.00),
        (NULL, 'pedro', 1000000000000002, 'pedro@example.com', 4491112233, '4491112233', NOW(), 1500.00);

INSERT INTO Registros(ID_R, ID_U, Fecha_Registro)
VALUES (1, NULL, NOW()),
		(2, NULL, NOW());

--Inner's Join que PODRIAN SER usados

SELECT 
	Usuarios.Nombre AS Cliente,
	Usuarios.Correo_Electronico AS Correo,
	Usuarios.No_Cuenta AS Cuenta,
    Movimientos.Tipo_Movimiento AS Movimiento,
    Movimientos.Fecha_Movimiento AS Fecha,
    Movimientos.Saldo_Movimiento AS Saldo,
    Movimientos.Saldo_Movimiento AS Saldo,
    Usuarios.Remitente AS Remitente,
    Usuarios.Destinatario AS Destinatario
FROM Usuarios
INNER JOIN Movimientos
	ON Usuarios.ID_U = Movimientos.ID_U;