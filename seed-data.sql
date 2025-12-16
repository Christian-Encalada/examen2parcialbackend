-- Script para insertar datos ficticios en la base de datos

-- Limpiar datos existentes (opcional)
-- TRUNCATE TABLE orders CASCADE;
-- TRUNCATE TABLE items CASCADE;

-- Insertar artículos de ejemplo
INSERT INTO items (name, description, price, stock, "createdAt") VALUES
('Laptop HP Pavilion', 'Laptop HP 15.6", Intel Core i5, 8GB RAM, 256GB SSD', 599.99, 15, NOW()),
('Mouse Logitech MX Master', 'Mouse inalámbrico ergonómico con 7 botones programables', 89.99, 30, NOW()),
('Teclado Mecánico RGB', 'Teclado mecánico gaming con switches azules y retroiluminación RGB', 129.99, 20, NOW()),
('Monitor Samsung 27"', 'Monitor Full HD IPS 27 pulgadas, 75Hz, FreeSync', 249.99, 12, NOW()),
('Auriculares Sony WH-1000XM4', 'Auriculares inalámbricos con cancelación de ruido activa', 299.99, 8, NOW()),
('Webcam Logitech C920', 'Webcam Full HD 1080p con micrófono estéreo integrado', 79.99, 25, NOW()),
('SSD Samsung 1TB', 'Unidad de estado sólido NVMe M.2 de 1TB, 3500MB/s', 119.99, 18, NOW()),
('Silla Gamer RGB', 'Silla ergonómica para gaming con soporte lumbar y reposabrazos 4D', 199.99, 10, NOW()),
('Micrófono Blue Yeti', 'Micrófono USB profesional para streaming y podcasting', 129.99, 14, NOW()),
('Router WiFi 6', 'Router inalámbrico AX3000 de doble banda con MU-MIMO', 149.99, 22, NOW()),
('Mouse Pad XXL', 'Alfombrilla de ratón extendida 90x40cm, bordes cosidos', 24.99, 50, NOW()),
('Cable HDMI 4K', 'Cable HDMI 2.1 de 2 metros, soporte 4K@120Hz', 19.99, 40, NOW()),
('Hub USB-C 7 en 1', 'Adaptador multipuerto USB-C con HDMI, USB 3.0 y lector SD', 39.99, 28, NOW()),
('Lámpara LED Escritorio', 'Lámpara de escritorio LED regulable con puerto USB', 34.99, 35, NOW()),
('Soporte Laptop Ajustable', 'Soporte elevador para laptop, aluminio, ajustable en altura', 44.99, 20, NOW());

-- Insertar pedidos de ejemplo
INSERT INTO orders ("itemId", quantity, "customerName", "customerAddress", "customerPhone", "createdAt") VALUES
(1, 1, 'Juan Pérez García', 'Av. Principal 123, Col. Centro, CDMX', '5512345678', NOW() - INTERVAL '2 days'),
(2, 2, 'María González López', 'Calle Reforma 456, Guadalajara, Jalisco', '3398765432', NOW() - INTERVAL '1 day'),
(3, 1, 'Carlos Martínez Sánchez', 'Blvd. Insurgentes 789, Monterrey, Nuevo León', '8187654321', NOW() - INTERVAL '5 hours'),
(5, 1, 'Ana Laura Rodríguez', 'Calle Juárez 321, Puebla, Puebla', '2221234567', NOW() - INTERVAL '3 hours'),
(4, 1, 'Roberto Silva Torres', 'Av. Universidad 654, Querétaro, Querétaro', '4429876543', NOW() - INTERVAL '1 hour'),
(7, 2, 'Laura Fernández Cruz', 'Calle Morelos 147, Mérida, Yucatán', '9991234567', NOW() - INTERVAL '30 minutes'),
(9, 1, 'Diego Ramírez Luna', 'Av. Tecnológico 258, León, Guanajuato', '4778765432', NOW() - INTERVAL '15 minutes');

-- Verificar datos insertados
SELECT 'Artículos insertados:' as info, COUNT(*) as total FROM items;
SELECT 'Pedidos insertados:' as info, COUNT(*) as total FROM orders;

-- Mostrar artículos con su stock
SELECT id, name, price, stock FROM items ORDER BY id;

-- Mostrar pedidos con información del artículo
SELECT 
    o.id as "ID Pedido",
    i.name as "Artículo",
    o.quantity as "Cantidad",
    o."customerName" as "Cliente",
    o."createdAt" as "Fecha"
FROM orders o
JOIN items i ON o."itemId" = i.id
ORDER BY o."createdAt" DESC;
