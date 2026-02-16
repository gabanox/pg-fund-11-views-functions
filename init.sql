-- Lab 11: Vistas y Funciones - Inicializacion de base de datos
-- Base de datos: lab_views_funcs

DROP DATABASE IF EXISTS lab_views_funcs;
CREATE DATABASE lab_views_funcs;
\c lab_views_funcs

-- Tabla de productos
CREATE TABLE productos (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(200) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    costo DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    activo BOOLEAN DEFAULT true
);

-- Tabla de ventas
CREATE TABLE ventas (
    id SERIAL PRIMARY KEY,
    producto_id INT REFERENCES productos(id),
    cantidad INT NOT NULL,
    fecha DATE NOT NULL,
    descuento DECIMAL(5,2) DEFAULT 0
);

-- Insertar 25 productos
INSERT INTO productos (nombre, categoria, precio, costo, stock, activo) VALUES
('Laptop Dell XPS 15', 'Computadoras', 4500.00, 3200.00, 15, true),
('MacBook Air M2', 'Computadoras', 5200.00, 3800.00, 10, true),
('Monitor Samsung 27"', 'Monitores', 1200.00, 800.00, 25, true),
('Monitor LG 32" 4K', 'Monitores', 1800.00, 1200.00, 18, true),
('Teclado Mecanico Keychron', 'Perifericos', 350.00, 180.00, 50, true),
('Mouse Logitech MX Master', 'Perifericos', 280.00, 150.00, 45, true),
('Auriculares Sony WH-1000', 'Audio', 950.00, 550.00, 30, true),
('Parlantes JBL Charge 5', 'Audio', 450.00, 250.00, 35, true),
('Webcam Logitech C920', 'Perifericos', 250.00, 120.00, 40, true),
('Disco SSD Samsung 1TB', 'Almacenamiento', 380.00, 200.00, 60, true),
('Disco SSD WD 2TB', 'Almacenamiento', 650.00, 380.00, 30, true),
('RAM Kingston 16GB DDR5', 'Componentes', 280.00, 160.00, 80, true),
('GPU NVIDIA RTX 4060', 'Componentes', 1400.00, 950.00, 12, true),
('Silla Ergonomica Herman', 'Mobiliario', 2800.00, 1800.00, 8, true),
('Escritorio Ajustable', 'Mobiliario', 1500.00, 900.00, 5, true),
('Hub USB-C Anker', 'Perifericos', 180.00, 80.00, 70, true),
('Cable HDMI 2.1 3m', 'Accesorios', 45.00, 15.00, 200, true),
('Mousepad XL Corsair', 'Accesorios', 120.00, 50.00, 90, true),
('Lampara LED Escritorio', 'Accesorios', 85.00, 35.00, 65, true),
('UPS CyberPower 1500VA', 'Energia', 520.00, 320.00, 20, true),
('Tablet iPad Air', 'Computadoras', 2800.00, 2000.00, 22, true),
('Impresora HP LaserJet', 'Perifericos', 680.00, 400.00, 15, true),
('Router WiFi 6 TP-Link', 'Redes', 320.00, 180.00, 40, true),
('Switch Red 8 puertos', 'Redes', 150.00, 70.00, 55, true),
('Cargador Universal 65W', 'Accesorios', 95.00, 40.00, 3, false);

-- Insertar 100 ventas distribuidas en el anio
INSERT INTO ventas (producto_id, cantidad, fecha, descuento)
SELECT
    (random() * 24 + 1)::INT AS producto_id,
    (random() * 4 + 1)::INT AS cantidad,
    DATE '2024-01-01' + (random() * 364)::INT AS fecha,
    CASE
        WHEN random() < 0.3 THEN (random() * 15 + 5)::DECIMAL(5,2)
        ELSE 0
    END AS descuento
FROM generate_series(1, 100);

-- Verificar datos
DO $$
DECLARE
    prod_count INT;
    vent_count INT;
BEGIN
    SELECT COUNT(*) INTO prod_count FROM productos;
    SELECT COUNT(*) INTO vent_count FROM ventas;
    RAISE NOTICE 'Productos: %, Ventas: %', prod_count, vent_count;
END $$;
