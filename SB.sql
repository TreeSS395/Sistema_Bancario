CREATE DATABASE Sistema_Bancario;

USE Sistema_Bancario;

-- 1.Tabla creada para almacenar a cualquier cliente que se registren.
-- 
CREATE TABLE Usuarios(
	ID_U INT(5) AUTO_INCREMENT PRIMARY KEY,
    Nombre VARCHAR(30),
    Correo_Electronico VARCHAR(30),
    Numero_Telefonico INT(10),
    Contraseña VARCHAR(20),
    Fecha_Registro DATETIME,
	Saldo DECIMAL(14, 2) NOT NULL UNIQUE);
    
-- 2.Tabla creada para almacenar todos los codigos reservados para administradores.

CREATE TABLE Codigo_Admin(
    ID_AC INT(5) AUTO_INCREMENT PRIMARY KEY,
    CODE VARCHAR(10) NOT NULL
);

-- 3.Tabla creada para almacenar a todos los administradores que se registren.
CREATE TABLE Administradores(
	ID_A INT(5) AUTO_INCREMENT PRIMARY KEY,
    ID_U INT,
	Nombre VARCHAR(30),
    Correo_Electronico VARCHAR(30),
    Contraseña VARCHAR(20),
    Codigo_Admin VARCHAR(6),
    Numero_Telefonico INT(10),
	FOREIGN KEY (ID_U) REFERENCES Usuarios (ID_U));

-- 4.Tabla creada para almacenar a todos los registros de cualquier usuario.
CREATE TABLE Registros(
	ID_R INT(5) AUTO_INCREMENT PRIMARY KEY,
    ID_U INT,
    FOREIGN KEY (ID_U) REFERENCES Usuarios (ID_U));
    
-- 5.Tabla creada para almacenar a todos los movimientos que se lleguen a realizar y mantener o cuidar cualquier anomalia.
CREATE TABLE Movimientos(
	ID_M INT(5) AUTO_INCREMENT PRIMARY KEY,
    ID_U INT,
    Tipo_Movimiento VARCHAR(20),
    Fecha_Movimiento DATETIME,
    Saldo_Movimiento INT(10),
    FOREIGN KEY (ID_U) REFERENCES Usuarios (ID_U));

-- 6.Implementacion de los codigos de admin.

INSERT INTO ADMINS_CODES(ID_ADMIN_CODE, CODE)
VALUES (NULL, '67'),(NULL, '69');

-- 7.Implementacion de los datos de las tabalas.

INSERT INTO ADMINS(ID_ADMIN, ID_ADMIN_CODE, NAME, PASSWORD, PHONE)
VALUES (NULL, 1, 'admin1', '4491234567');

INSERT INTO CLIENTS(ID_CLIENT, NAME, PASSWORD, PHONE)
VALUES (NULL, 'pepe','4490987866'),
		(NULL, 'maria', '4491112233');

INSERT INTO ACCOUNTS(ID_AC, ID_CLIENT, ACCOUNT_NUMBER)
VALUES (NULL, 1, '1000000000000001'),
		(NULL, 2, '1000000000000002');

