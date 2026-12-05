use tienda_DB

-- PRÁCTICA FINAL - BASE DE DATOS tienda_DB
-- =====================================================

SET NAMES utf8mb4;

-- =====================================================
-- PARTE 1: CREACIÓN DE LA BASE DE DATOS Y TABLAS
-- =====================================================

DROP DATABASE IF EXISTS tienda_DB;
CREATE DATABASE tienda_DB CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE tienda_DB;

-- 1. Tabla clientes
CREATE TABLE clientes (
    id_cliente INT NOT NULL AUTO_INCREMENT,
    nombre     VARCHAR(50)  NOT NULL,
    apellido   VARCHAR(50)  NOT NULL,
    email      VARCHAR(100) NOT NULL,
    telefono   VARCHAR(20),
    ciudad     VARCHAR(50),
    PRIMARY KEY (id_cliente)
) ENGINE=InnoDB;

-- 2. Tabla productos
CREATE TABLE productos (
    id_producto     INT NOT NULL AUTO_INCREMENT,
    nombre_producto VARCHAR(100)  NOT NULL,
    categoria       VARCHAR(50),
    precio          DECIMAL(10,2) NOT NULL,
    stock           INT NOT NULL DEFAULT 0,
    PRIMARY KEY (id_producto)
) ENGINE=InnoDB;

-- 3. Tabla pedidos
CREATE TABLE pedidos (
    id_pedido  INT NOT NULL AUTO_INCREMENT,
    id_cliente INT NOT NULL,
    fecha      DATE NOT NULL,
    estado     VARCHAR(20) NOT NULL DEFAULT 'Pendiente',
    PRIMARY KEY (id_pedido),
    CONSTRAINT fk_pedidos_clientes
        FOREIGN KEY (id_cliente) REFERENCES clientes (id_cliente)
) ENGINE=InnoDB;

-- 4. Tabla detalles_pedidos
CREATE TABLE detalles_pedidos (
    id_detalle      INT NOT NULL AUTO_INCREMENT,
    id_pedido       INT NOT NULL,
    id_producto     INT NOT NULL,
    cantidad        INT NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (id_detalle),
    CONSTRAINT fk_detalles_pedidos
        FOREIGN KEY (id_pedido) REFERENCES pedidos (id_pedido),
    CONSTRAINT fk_detalles_productos
        FOREIGN KEY (id_producto) REFERENCES productos (id_producto)
) ENGINE=InnoDB;

-- =====================================================
-- INSERCIÓN DE DATOS (mínimo 15 registros por tabla)
-- =====================================================

-- Clientes (15 registros)
INSERT INTO clientes (id_cliente, nombre, apellido, email, telefono, ciudad) VALUES
(1,  'Juan',    'Pérez',     'juan.perez@email.com',     '809-555-0101', 'La Vega'),
(2,  'María',   'López',     'maria.lopez@email.com',    '809-555-0102', 'Santiago'),
(3,  'José',    'Martínez',  'jose.martinez@email.com',  '809-555-0103', 'Santo Domingo'),
(4,  'Ana',     'Gómez',     'ana.gomez@email.com',      '809-555-0104', 'La Vega'),
(5,  'Carlos',  'Rodríguez', 'carlos.rodriguez@email.com','809-555-0105','Moca'),
(6,  'Julia',   'Fernández', 'julia.fernandez@email.com','809-555-0106', 'Santiago'),
(7,  'Luis',    'Sánchez',   'luis.sanchez@email.com',   '809-555-0107', 'Bonao'),
(8,  'Jorge',   'Ramírez',   'jorge.ramirez@email.com',  '809-555-0108', 'Santo Domingo'),
(9,  'Laura',   'Torres',    'laura.torres@email.com',   '809-555-0109', 'La Vega'),
(10, 'Pedro',   'Díaz',      'pedro.diaz@email.com',     '809-555-0110', 'Puerto Plata'),
(11, 'Jessica', 'Castillo',  'jessica.castillo@email.com','809-555-0111','Santiago'),
(12, 'Miguel',  'Herrera',   'miguel.herrera@email.com', '809-555-0112', 'San Francisco'),
(13, 'Sofía',   'Morales',   'sofia.morales@email.com',  '809-555-0113', 'La Vega'),
(14, 'Javier',  'Núñez',     'javier.nunez@email.com',   '809-555-0114', 'Moca'),
(15, 'Carmen',  'Ortiz',     'carmen.ortiz@email.com',   '809-555-0115', 'Bonao');

-- Productos (15 registros)
INSERT INTO productos (id_producto, nombre_producto, categoria, precio, stock) VALUES
(1,  'Laptop HP 15',          'Computadoras', 650.00, 20),
(2,  'Mouse inalámbrico',     'Accesorios',    15.99, 100),
(3,  'Teclado mecánico',      'Accesorios',    85.50, 50),
(4,  'Monitor 24 pulgadas',   'Monitores',    180.00, 30),
(5,  'Audífonos Bluetooth',   'Audio',         45.00, 60),
(6,  'Impresora multifunción','Impresoras',   120.00, 25),
(7,  'Disco duro externo 1TB','Almacenamiento',70.00, 40),
(8,  'Memoria USB 64GB',      'Almacenamiento',12.50, 150),
(9,  'Webcam HD',             'Accesorios',    35.00, 45),
(10, 'Tablet 10 pulgadas',    'Tablets',      230.00, 18),
(11, 'Cargador portátil',     'Accesorios',    25.00, 80),
(12, 'Router WiFi',           'Redes',         55.00, 35),
(13, 'Bocina Bluetooth',      'Audio',         60.00, 55),
(14, 'Smartwatch',            'Wearables',    150.00, 22),
(15, 'Cable HDMI',            'Accesorios',     8.00, 200);

-- Pedidos (15 registros)
INSERT INTO pedidos (id_pedido, id_cliente, fecha, estado) VALUES
(1,  1,  '2026-01-05', 'Entregado'),
(2,  1,  '2026-02-10', 'Entregado'),
(3,  2,  '2026-02-14', 'Entregado'),
(4,  3,  '2026-03-01', 'Enviado'),
(5,  4,  '2026-03-12', 'Entregado'),
(6,  5,  '2026-03-20', 'Pendiente'),
(7,  6,  '2026-04-02', 'Entregado'),
(8,  7,  '2026-04-15', 'Enviado'),
(9,  8,  '2026-05-03', 'Entregado'),
(10, 9,  '2026-05-18', 'Pendiente'),
(11, 10, '2026-06-07', 'Entregado'),
(12, 11, '2026-06-21', 'Enviado'),
(13, 12, '2026-07-09', 'Entregado'),
(14, 1,  '2026-08-15', 'Pendiente'),
(15, 13, '2026-09-01', 'Entregado');

-- Detalles de pedidos (20 registros)
INSERT INTO detalles_pedidos (id_detalle, id_pedido, id_producto, cantidad, precio_unitario) VALUES
(1,  1,  1,  1, 650.00),
(2,  1,  2,  2,  15.99),
(3,  2,  5,  1,  45.00),
(4,  3,  4,  1, 180.00),
(5,  3,  3,  1,  85.50),
(6,  4,  10, 1, 230.00),
(7,  5,  6,  1, 120.00),
(8,  5,  8,  3,  12.50),
(9,  6,  7,  2,  70.00),
(10, 7,  9,  1,  35.00),
(11, 7,  11, 2,  25.00),
(12, 8,  12, 1,  55.00),
(13, 9,  14, 1, 150.00),
(14, 10, 13, 2,  60.00),
(15, 11, 15, 5,   8.00),
(16, 11, 2,  1,  15.99),
(17, 12, 3,  1,  85.50),
(18, 13, 1,  1, 650.00),
(19, 14, 4,  2, 180.00),
(20, 15, 5,  2,  45.00);

-- =====================================================
-- PARTE 2: CONSULTAS EN ÁLGEBRA RELACIONAL Y SQL
-- =====================================================

-- -----------------------------------------------------
-- EJERCICIO 1
-- Clientes cuyo nombre empieza con J
-- Álgebra relacional: σ nombre LIKE 'J%' (clientes)
-- -----------------------------------------------------
SELECT *
FROM clientes
WHERE nombre LIKE 'J%';

-- -----------------------------------------------------
-- EJERCICIO 2
-- Productos con precio mayor a 100
-- Álgebra relacional: σ precio > 100 (productos)
-- -----------------------------------------------------
SELECT *
FROM productos
WHERE precio > 100;

-- -----------------------------------------------------
-- EJERCICIO 3
-- Nombre de los clientes junto con los productos que han comprado
-- Álgebra relacional:
-- π clientes.nombre, productos.nombre_producto
--   (clientes ⋈ pedidos ⋈ detalles_pedidos ⋈ productos)
-- -----------------------------------------------------
SELECT DISTINCT
    c.nombre,
    c.apellido,
    p.nombre_producto
FROM clientes c
INNER JOIN pedidos pe
    ON c.id_cliente = pe.id_cliente
INNER JOIN detalles_pedidos dp
    ON pe.id_pedido = dp.id_pedido
INNER JOIN productos p
    ON dp.id_producto = p.id_producto
ORDER BY c.nombre, p.nombre_producto;

-- -----------------------------------------------------
-- EJERCICIO 4
-- Pedidos realizados por el cliente con id = 1
-- Álgebra relacional: σ id_cliente = 1 (pedidos)
-- -----------------------------------------------------
SELECT *
FROM pedidos
WHERE id_cliente = 1;

-- -----------------------------------------------------
-- EJERCICIO 5
-- Total de dinero gastado por cada cliente en sus pedidos
-- Álgebra relacional:
-- id_cliente, nombre 𝒢 SUM(cantidad * precio_unitario)
--   (clientes ⋈ pedidos ⋈ detalles_pedidos)
-- -----------------------------------------------------
SELECT
    c.id_cliente,
    c.nombre,
    c.apellido,
    SUM(dp.cantidad * dp.precio_unitario) AS total_gastado
FROM clientes c
INNER JOIN pedidos pe
    ON c.id_cliente = pe.id_cliente
INNER JOIN detalles_pedidos dp
    ON pe.id_pedido = dp.id_pedido
GROUP BY c.id_cliente, c.nombre, c.apellido
ORDER BY total_gastado DESC;