-- 1. CREACIÓN DE LA BASE DE DATOS
CREATE DATABASE GestionNegocio;
GO
USE GestionNegocio;
GO

-- 2. TABLA DE AUDITORÍA (Requisito 6)
CREATE TABLE Auditoria (
    IdLog INT PRIMARY KEY IDENTITY(1,1),
    Tabla VARCHAR(50),
    Accion VARCHAR(20),
    Fecha DATETIME DEFAULT GETDATE(),
    Usuario VARCHAR(100)
);

-- 3. TABLA PRODUCTO
CREATE TABLE Producto (
    IdProducto INT PRIMARY KEY IDENTITY(1,1),
    Nombre VARCHAR(100) NOT NULL,
    Precio DECIMAL(18,2) NOT NULL CHECK (Precio > 0),
    Stock INT NOT NULL CHECK (Stock >= 0)
);

-- 4. TABLA PEDIDO
CREATE TABLE Pedido (
    IdPedido INT PRIMARY KEY IDENTITY(1,1),
    Fecha DATETIME DEFAULT GETDATE(),
    Cliente VARCHAR(100) NOT NULL,
    IdProducto INT NOT NULL,
    Cantidad INT NOT NULL CHECK (Cantidad > 0),
    CONSTRAINT FK_Pedido_Producto FOREIGN KEY (IdProducto) REFERENCES Producto(IdProducto)
);

-- 5. TABLA DESPACHO
CREATE TABLE Despacho (
    IdDespacho INT PRIMARY KEY IDENTITY(1,1),
    IdPedido INT NOT NULL,
    FechaDespacho DATETIME,
    Estado VARCHAR(20) DEFAULT 'Pendiente', -- Pendiente, Enviado, Entregado
    CONSTRAINT FK_Despacho_Pedido FOREIGN KEY (IdPedido) REFERENCES Pedido(IdPedido)
);

-- INSERTAR 5 REGISTROS DE EJEMPLO
INSERT INTO Producto (Nombre, Precio, Stock) VALUES 
('Laptop Dell', 1200.00, 15),
('Mouse Logi', 25.00, 50),
('Monitor 24p', 200.00, 8),
('Teclado Mecanico', 80.00, 20),
('Impresora HP', 150.00, 5);

INSERT INTO Pedido (Cliente, IdProducto, Cantidad) VALUES 
('Juan Perez', 1, 2),
('Maria Lopez', 2, 5),
('Carlos Ruiz', 3, 1),
('Ana Garcia', 1, 1),
('Soporte Tech', 5, 2);

INSERT INTO Despacho (IdPedido, FechaDespacho, Estado) VALUES 
(1, GETDATE(), 'Enviado'),
(2, NULL, 'Pendiente'),
(3, GETDATE(), 'Entregado'),
(4, NULL, 'Pendiente'),
(5, GETDATE(), 'Enviado');
