-- Datos completos para Licorera Bar Beer
-- Este archivo contiene datos de ejemplo para todas las tablas

-- ============================================
-- USUARIOS
-- ============================================
-- Nota: Las contraseñas están hasheadas con BCrypt
-- admin123, cliente123, empleado123

INSERT INTO usuarios (nombre, email, password, rol, activo) VALUES
('Administrador', 'Admin', '$2b$12$yWjiOkXK2KfTjxSkfNZhre/jLD.2/P6NOfOokv9HpQemdM.3CxSVO', 'ADMIN', true),
('Juan Pérez', 'juan.perez@email.com', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iwK8pJ0C', 'CLIENTE', true),
('María González', 'maria.gonzalez@email.com', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iwK8pJ0C', 'CLIENTE', true),
('Carlos Rodríguez', 'carlos.rodriguez@email.com', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iwK8pJ0C', 'CLIENTE', true),
('Ana Martínez', 'ana.martinez@email.com', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iwK8pJ0C', 'CLIENTE', true),
('Luis Hernández', 'luis.hernandez@email.com', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iwK8pJ0C', 'CLIENTE', true),
('Empleado Ventas', 'ventas@licorerabarbeer.com', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iwK8pJ0C', 'EMPLEADO', true),
('Empleado Inventario', 'inventario@licorerabarbeer.com', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iwK8pJ0C', 'EMPLEADO', true)
ON CONFLICT (email) DO NOTHING;

-- ============================================
-- CATEGORÍAS (si no existen)
-- ============================================
INSERT INTO categorias (nombre, descripcion, activa) VALUES
('Cervezas', 'Variedad de cervezas nacionales e importadas', true),
('Licores', 'Licores de alta calidad', true),
('Vinos', 'Vinos tintos, blancos y espumosos', true),
('Whisky', 'Whisky nacional e importado', true),
('Ron', 'Ron de diferentes marcas y añejos', true),
('Vodka', 'Vodka premium', true),
('Tequila', 'Tequila 100% agave', true),
('Aperitivos', 'Aperitivos y digestivos', true)
ON CONFLICT (nombre) DO NOTHING;

-- ============================================
-- PRODUCTOS
-- ============================================

-- Cervezas (categoria_id = 1)
INSERT INTO productos (nombre, descripcion, precio, stock, stock_minimo, categoria_id, imagen_url, activo) VALUES
('Aguila Light 350ml', 'Cerveza ligera colombiana', 2500.00, 120, 20, 1, NULL, true),
('Poker 350ml', 'Cerveza colombiana tradicional', 2500.00, 150, 20, 1, NULL, true),
('Club Colombia Dorada 330ml', 'Cerveza premium colombiana', 3500.00, 80, 15, 1, NULL, true),
('Corona Extra 330ml', 'Cerveza mexicana importada', 4500.00, 60, 10, 1, NULL, true),
('Heineken 330ml', 'Cerveza holandesa premium', 5000.00, 50, 10, 1, NULL, true),
('Budweiser 330ml', 'Cerveza americana', 4000.00, 45, 10, 1, NULL, true),
('Stella Artois 330ml', 'Cerveza belga premium', 5500.00, 40, 10, 1, NULL, true),
('Miller Lite 330ml', 'Cerveza ligera americana', 4200.00, 35, 10, 1, NULL, true),

-- Licores (categoria_id = 2)
('Aguardiente Antioqueño 750ml', 'Aguardiente colombiano tradicional', 25000.00, 30, 5, 2, NULL, true),
('Aguardiente Nariño 750ml', 'Aguardiente premium colombiano', 28000.00, 25, 5, 2, NULL, true),
('Baileys Original 750ml', 'Licor de crema irlandés', 85000.00, 15, 3, 2, NULL, true),
('Kahlúa 750ml', 'Licor de café mexicano', 65000.00, 18, 3, 2, NULL, true),
('Amaretto Disaronno 750ml', 'Licor italiano de almendras', 75000.00, 12, 3, 2, NULL, true),
('Jägermeister 750ml', 'Licor alemán de hierbas', 95000.00, 10, 3, 2, NULL, true),

-- Vinos (categoria_id = 3)
('Vino Tinto Gato Negro 750ml', 'Vino tinto chileno', 25000.00, 40, 10, 3, NULL, true),
('Vino Blanco Gato Negro 750ml', 'Vino blanco chileno', 25000.00, 35, 10, 3, NULL, true),
('Vino Tinto Concha y Toro 750ml', 'Vino tinto premium chileno', 45000.00, 25, 5, 3, NULL, true),
('Vino Espumoso Freixenet 750ml', 'Cava español', 55000.00, 20, 5, 3, NULL, true),
('Vino Tinto Casillero del Diablo 750ml', 'Vino tinto chileno premium', 50000.00, 22, 5, 3, NULL, true),
('Vino Rosado Gato Negro 750ml', 'Vino rosado chileno', 25000.00, 30, 10, 3, NULL, true),

-- Whisky (categoria_id = 4)
('Old Parr 750ml', 'Whisky escocés premium', 120000.00, 15, 3, 4, NULL, true),
('Johnnie Walker Red Label 750ml', 'Whisky escocés', 85000.00, 20, 5, 4, NULL, true),
('Johnnie Walker Black Label 750ml', 'Whisky escocés premium', 180000.00, 12, 3, 4, NULL, true),
('Buchanans 750ml', 'Whisky escocés', 95000.00, 18, 5, 4, NULL, true),
('Chivas Regal 12 años 750ml', 'Whisky escocés premium', 200000.00, 10, 3, 4, NULL, true),
('Jack Daniels 750ml', 'Whisky americano', 150000.00, 14, 3, 4, NULL, true),
('Jameson 750ml', 'Whisky irlandés', 110000.00, 16, 5, 4, NULL, true),

-- Ron (categoria_id = 5)
('Ron Medellín Añejo 750ml', 'Ron colombiano añejo', 35000.00, 40, 10, 5, NULL, true),
('Ron Medellín 12 años 750ml', 'Ron colombiano premium', 55000.00, 25, 5, 5, NULL, true),
('Ron Bacardí Superior 750ml', 'Ron puertorriqueño', 45000.00, 30, 8, 5, NULL, true),
('Ron Bacardí Añejo 750ml', 'Ron puertorriqueño añejo', 65000.00, 20, 5, 5, NULL, true),
('Ron Flor de Caña 4 años 750ml', 'Ron nicaragüense', 40000.00, 28, 8, 5, NULL, true),
('Ron Flor de Caña 12 años 750ml', 'Ron nicaragüense premium', 85000.00, 15, 5, 5, NULL, true),
('Ron Zacapa 23 años 750ml', 'Ron guatemalteco ultra premium', 250000.00, 8, 2, 5, NULL, true),

-- Vodka (categoria_id = 6)
('Vodka Smirnoff 750ml', 'Vodka ruso', 45000.00, 35, 10, 6, NULL, true),
('Vodka Absolut 750ml', 'Vodka sueco', 55000.00, 30, 8, 6, NULL, true),
('Vodka Grey Goose 750ml', 'Vodka francés premium', 120000.00, 12, 3, 6, NULL, true),
('Vodka Belvedere 750ml', 'Vodka polaco premium', 130000.00, 10, 3, 6, NULL, true),
('Vodka Ciroc 750ml', 'Vodka francés premium', 110000.00, 14, 3, 6, NULL, true),

-- Tequila (categoria_id = 7)
('Tequila Jose Cuervo Especial 750ml', 'Tequila mexicano', 65000.00, 25, 5, 7, NULL, true),
('Tequila Don Julio Blanco 750ml', 'Tequila mexicano premium', 150000.00, 12, 3, 7, NULL, true),
('Tequila Don Julio 70 750ml', 'Tequila mexicano ultra premium', 280000.00, 8, 2, 7, NULL, true),
('Tequila Patrón Silver 750ml', 'Tequila mexicano premium', 200000.00, 10, 3, 7, NULL, true),
('Tequila Herradura Reposado 750ml', 'Tequila mexicano añejo', 180000.00, 11, 3, 7, NULL, true),

-- Aperitivos (categoria_id = 8)
('Campari 750ml', 'Aperitivo italiano', 75000.00, 20, 5, 8, NULL, true),
('Aperol 750ml', 'Aperitivo italiano', 65000.00, 22, 5, 8, NULL, true),
('Vermut Martini Rosso 750ml', 'Vermut italiano', 45000.00, 18, 5, 8, NULL, true),
('Fernet Branca 750ml', 'Aperitivo italiano amargo', 55000.00, 15, 5, 8, NULL, true),
('Cynar 750ml', 'Aperitivo italiano', 60000.00, 12, 5, 8, NULL, true);

-- ============================================
-- PEDIDOS
-- ============================================
-- Usar subconsultas para obtener los IDs reales de los usuarios por email
INSERT INTO pedidos (usuario_id, estado, total, direccion_entrega, telefono, notas, fecha_creacion) VALUES
((SELECT id FROM usuarios WHERE email = 'juan.perez@email.com'), 'COMPLETADO', 125000.00, 'Calle 123 #45-67, Bogotá', '3001234567', 'Entregar antes de las 6pm', CURRENT_TIMESTAMP - INTERVAL '5 days'),
((SELECT id FROM usuarios WHERE email = 'maria.gonzalez@email.com'), 'EN_PROCESO', 85000.00, 'Carrera 78 #12-34, Medellín', '3002345678', 'Llamar antes de entregar', CURRENT_TIMESTAMP - INTERVAL '2 days'),
((SELECT id FROM usuarios WHERE email = 'carlos.rodriguez@email.com'), 'PENDIENTE', 95000.00, 'Avenida 56 #89-10, Cali', '3003456789', NULL, CURRENT_TIMESTAMP - INTERVAL '1 day'),
((SELECT id FROM usuarios WHERE email = 'ana.martinez@email.com'), 'COMPLETADO', 150000.00, 'Calle 90 #11-22, Barranquilla', '3004567890', 'Pago contra entrega', CURRENT_TIMESTAMP - INTERVAL '7 days'),
((SELECT id FROM usuarios WHERE email = 'luis.hernandez@email.com'), 'CANCELADO', 65000.00, 'Carrera 45 #67-89, Bucaramanga', '3005678901', 'Cliente canceló', CURRENT_TIMESTAMP - INTERVAL '3 days'),
((SELECT id FROM usuarios WHERE email = 'juan.perez@email.com'), 'COMPLETADO', 75000.00, 'Calle 123 #45-67, Bogotá', '3001234567', 'Cliente frecuente', CURRENT_TIMESTAMP - INTERVAL '10 days'),
((SELECT id FROM usuarios WHERE email = 'maria.gonzalez@email.com'), 'COMPLETADO', 200000.00, 'Carrera 78 #12-34, Medellín', '3002345678', 'Pedido grande', CURRENT_TIMESTAMP - INTERVAL '15 days'),
((SELECT id FROM usuarios WHERE email = 'carlos.rodriguez@email.com'), 'EN_PROCESO', 55000.00, 'Avenida 56 #89-10, Cali', '3003456789', NULL, CURRENT_TIMESTAMP - INTERVAL '6 hours');

-- ============================================
-- DETALLES DE PEDIDOS
-- ============================================
-- Usar subconsultas para obtener los IDs reales de pedidos y productos
-- Pedido 1 (Juan Pérez - COMPLETADO)
INSERT INTO detalle_pedido (pedido_id, producto_id, cantidad, precio_unitario, subtotal)
SELECT p.id, pr.id, 20, 2500.00, 50000.00
FROM pedidos p
CROSS JOIN productos pr
WHERE p.usuario_id = (SELECT id FROM usuarios WHERE email = 'juan.perez@email.com')
  AND p.estado = 'COMPLETADO'
  AND p.total = 125000.00
  AND pr.nombre = 'Aguila Light 350ml'
ORDER BY p.fecha_creacion DESC
LIMIT 1;

INSERT INTO detalle_pedido (pedido_id, producto_id, cantidad, precio_unitario, subtotal)
SELECT p.id, pr.id, 30, 2500.00, 75000.00
FROM pedidos p
CROSS JOIN productos pr
WHERE p.usuario_id = (SELECT id FROM usuarios WHERE email = 'juan.perez@email.com')
  AND p.estado = 'COMPLETADO'
  AND p.total = 125000.00
  AND pr.nombre = 'Poker 350ml'
ORDER BY p.fecha_creacion DESC
LIMIT 1;

-- Pedido 2 (María González - EN_PROCESO)
INSERT INTO detalle_pedido (pedido_id, producto_id, cantidad, precio_unitario, subtotal)
SELECT p.id, pr.id, 1, 25000.00, 25000.00
FROM pedidos p
CROSS JOIN productos pr
WHERE p.usuario_id = (SELECT id FROM usuarios WHERE email = 'maria.gonzalez@email.com')
  AND p.estado = 'EN_PROCESO'
  AND p.total = 85000.00
  AND pr.nombre = 'Aguardiente Antioqueño 750ml'
ORDER BY p.fecha_creacion DESC
LIMIT 1;

INSERT INTO detalle_pedido (pedido_id, producto_id, cantidad, precio_unitario, subtotal)
SELECT p.id, pr.id, 2, 25000.00, 50000.00
FROM pedidos p
CROSS JOIN productos pr
WHERE p.usuario_id = (SELECT id FROM usuarios WHERE email = 'maria.gonzalez@email.com')
  AND p.estado = 'EN_PROCESO'
  AND p.total = 85000.00
  AND pr.nombre = 'Vino Tinto Gato Negro 750ml'
ORDER BY p.fecha_creacion DESC
LIMIT 1;

INSERT INTO detalle_pedido (pedido_id, producto_id, cantidad, precio_unitario, subtotal)
SELECT p.id, pr.id, 4, 2500.00, 10000.00
FROM pedidos p
CROSS JOIN productos pr
WHERE p.usuario_id = (SELECT id FROM usuarios WHERE email = 'maria.gonzalez@email.com')
  AND p.estado = 'EN_PROCESO'
  AND p.total = 85000.00
  AND pr.nombre = 'Aguila Light 350ml'
ORDER BY p.fecha_creacion DESC
LIMIT 1;

-- Pedido 3 (Carlos Rodríguez - PENDIENTE)
INSERT INTO detalle_pedido (pedido_id, producto_id, cantidad, precio_unitario, subtotal)
SELECT p.id, pr.id, 1, 85000.00, 85000.00
FROM pedidos p
CROSS JOIN productos pr
WHERE p.usuario_id = (SELECT id FROM usuarios WHERE email = 'carlos.rodriguez@email.com')
  AND p.estado = 'PENDIENTE'
  AND p.total = 95000.00
  AND pr.nombre = 'Johnnie Walker Red Label 750ml'
ORDER BY p.fecha_creacion DESC
LIMIT 1;

INSERT INTO detalle_pedido (pedido_id, producto_id, cantidad, precio_unitario, subtotal)
SELECT p.id, pr.id, 4, 2500.00, 10000.00
FROM pedidos p
CROSS JOIN productos pr
WHERE p.usuario_id = (SELECT id FROM usuarios WHERE email = 'carlos.rodriguez@email.com')
  AND p.estado = 'PENDIENTE'
  AND p.total = 95000.00
  AND pr.nombre = 'Aguila Light 350ml'
ORDER BY p.fecha_creacion DESC
LIMIT 1;

-- Pedido 4 (Ana Martínez - COMPLETADO)
INSERT INTO detalle_pedido (pedido_id, producto_id, cantidad, precio_unitario, subtotal)
SELECT p.id, pr.id, 1, 120000.00, 120000.00
FROM pedidos p
CROSS JOIN productos pr
WHERE p.usuario_id = (SELECT id FROM usuarios WHERE email = 'ana.martinez@email.com')
  AND p.estado = 'COMPLETADO'
  AND p.total = 150000.00
  AND pr.nombre = 'Old Parr 750ml'
ORDER BY p.fecha_creacion DESC
LIMIT 1;

INSERT INTO detalle_pedido (pedido_id, producto_id, cantidad, precio_unitario, subtotal)
SELECT p.id, pr.id, 12, 2500.00, 30000.00
FROM pedidos p
CROSS JOIN productos pr
WHERE p.usuario_id = (SELECT id FROM usuarios WHERE email = 'ana.martinez@email.com')
  AND p.estado = 'COMPLETADO'
  AND p.total = 150000.00
  AND pr.nombre = 'Aguila Light 350ml'
ORDER BY p.fecha_creacion DESC
LIMIT 1;

-- Pedido 5 (Luis Hernández - CANCELADO)
INSERT INTO detalle_pedido (pedido_id, producto_id, cantidad, precio_unitario, subtotal)
SELECT p.id, pr.id, 1, 85000.00, 85000.00
FROM pedidos p
CROSS JOIN productos pr
WHERE p.usuario_id = (SELECT id FROM usuarios WHERE email = 'luis.hernandez@email.com')
  AND p.estado = 'CANCELADO'
  AND p.total = 65000.00
  AND pr.nombre = 'Baileys Original 750ml'
ORDER BY p.fecha_creacion DESC
LIMIT 1;

-- Pedido 6 (Juan Pérez - COMPLETADO - segundo pedido)
INSERT INTO detalle_pedido (pedido_id, producto_id, cantidad, precio_unitario, subtotal)
SELECT p.id, pr.id, 2, 25000.00, 50000.00
FROM pedidos p
CROSS JOIN productos pr
WHERE p.usuario_id = (SELECT id FROM usuarios WHERE email = 'juan.perez@email.com')
  AND p.estado = 'COMPLETADO'
  AND p.total = 75000.00
  AND pr.nombre = 'Aguardiente Antioqueño 750ml'
ORDER BY p.fecha_creacion DESC
LIMIT 1;

INSERT INTO detalle_pedido (pedido_id, producto_id, cantidad, precio_unitario, subtotal)
SELECT p.id, pr.id, 10, 2500.00, 25000.00
FROM pedidos p
CROSS JOIN productos pr
WHERE p.usuario_id = (SELECT id FROM usuarios WHERE email = 'juan.perez@email.com')
  AND p.estado = 'COMPLETADO'
  AND p.total = 75000.00
  AND pr.nombre = 'Aguila Light 350ml'
ORDER BY p.fecha_creacion DESC
LIMIT 1;

-- Pedido 7 (María González - COMPLETADO - segundo pedido)
INSERT INTO detalle_pedido (pedido_id, producto_id, cantidad, precio_unitario, subtotal)
SELECT p.id, pr.id, 1, 200000.00, 200000.00
FROM pedidos p
CROSS JOIN productos pr
WHERE p.usuario_id = (SELECT id FROM usuarios WHERE email = 'maria.gonzalez@email.com')
  AND p.estado = 'COMPLETADO'
  AND p.total = 200000.00
  AND pr.nombre = 'Chivas Regal 12 años 750ml'
ORDER BY p.fecha_creacion DESC
LIMIT 1;

-- Pedido 8 (Carlos Rodríguez - EN_PROCESO - segundo pedido)
INSERT INTO detalle_pedido (pedido_id, producto_id, cantidad, precio_unitario, subtotal)
SELECT p.id, pr.id, 2, 25000.00, 50000.00
FROM pedidos p
CROSS JOIN productos pr
WHERE p.usuario_id = (SELECT id FROM usuarios WHERE email = 'carlos.rodriguez@email.com')
  AND p.estado = 'EN_PROCESO'
  AND p.total = 55000.00
  AND pr.nombre = 'Vino Tinto Gato Negro 750ml'
ORDER BY p.fecha_creacion DESC
LIMIT 1;

INSERT INTO detalle_pedido (pedido_id, producto_id, cantidad, precio_unitario, subtotal)
SELECT p.id, pr.id, 2, 2500.00, 5000.00
FROM pedidos p
CROSS JOIN productos pr
WHERE p.usuario_id = (SELECT id FROM usuarios WHERE email = 'carlos.rodriguez@email.com')
  AND p.estado = 'EN_PROCESO'
  AND p.total = 55000.00
  AND pr.nombre = 'Aguila Light 350ml'
ORDER BY p.fecha_creacion DESC
LIMIT 1;

-- ============================================
-- MOVIMIENTOS DE INVENTARIO
-- ============================================
-- Usar subconsultas para obtener los IDs reales de productos y usuarios

-- Entradas iniciales de inventario
INSERT INTO movimientos_inventario (producto_id, tipo_movimiento, cantidad, motivo, usuario_id, fecha_movimiento)
SELECT pr.id, 'ENTRADA', 120, 'Compra inicial de inventario', 
       (SELECT id FROM usuarios WHERE email = 'admin@licorerabarbeer.com'),
       CURRENT_TIMESTAMP - INTERVAL '30 days'
FROM productos pr WHERE pr.nombre = 'Aguila Light 350ml';

INSERT INTO movimientos_inventario (producto_id, tipo_movimiento, cantidad, motivo, usuario_id, fecha_movimiento)
SELECT pr.id, 'ENTRADA', 150, 'Compra inicial de inventario',
       (SELECT id FROM usuarios WHERE email = 'admin@licorerabarbeer.com'),
       CURRENT_TIMESTAMP - INTERVAL '30 days'
FROM productos pr WHERE pr.nombre = 'Poker 350ml';

INSERT INTO movimientos_inventario (producto_id, tipo_movimiento, cantidad, motivo, usuario_id, fecha_movimiento)
SELECT pr.id, 'ENTRADA', 80, 'Compra inicial de inventario',
       (SELECT id FROM usuarios WHERE email = 'admin@licorerabarbeer.com'),
       CURRENT_TIMESTAMP - INTERVAL '30 days'
FROM productos pr WHERE pr.nombre = 'Club Colombia Dorada 330ml';

INSERT INTO movimientos_inventario (producto_id, tipo_movimiento, cantidad, motivo, usuario_id, fecha_movimiento)
SELECT pr.id, 'ENTRADA', 30, 'Compra inicial de inventario',
       (SELECT id FROM usuarios WHERE email = 'admin@licorerabarbeer.com'),
       CURRENT_TIMESTAMP - INTERVAL '30 days'
FROM productos pr WHERE pr.nombre = 'Aguardiente Antioqueño 750ml';

INSERT INTO movimientos_inventario (producto_id, tipo_movimiento, cantidad, motivo, usuario_id, fecha_movimiento)
SELECT pr.id, 'ENTRADA', 40, 'Compra inicial de inventario',
       (SELECT id FROM usuarios WHERE email = 'admin@licorerabarbeer.com'),
       CURRENT_TIMESTAMP - INTERVAL '30 days'
FROM productos pr WHERE pr.nombre = 'Vino Tinto Gato Negro 750ml';

INSERT INTO movimientos_inventario (producto_id, tipo_movimiento, cantidad, motivo, usuario_id, fecha_movimiento)
SELECT pr.id, 'ENTRADA', 20, 'Compra inicial de inventario',
       (SELECT id FROM usuarios WHERE email = 'admin@licorerabarbeer.com'),
       CURRENT_TIMESTAMP - INTERVAL '30 days'
FROM productos pr WHERE pr.nombre = 'Johnnie Walker Red Label 750ml';

INSERT INTO movimientos_inventario (producto_id, tipo_movimiento, cantidad, motivo, usuario_id, fecha_movimiento)
SELECT pr.id, 'ENTRADA', 15, 'Compra inicial de inventario',
       (SELECT id FROM usuarios WHERE email = 'admin@licorerabarbeer.com'),
       CURRENT_TIMESTAMP - INTERVAL '30 days'
FROM productos pr WHERE pr.nombre = 'Old Parr 750ml';

-- Salidas por pedidos (basadas en los detalles de pedido existentes)
-- Estas se crearán automáticamente cuando se inserten los detalles de pedido
-- pero las agregamos aquí para tener un historial completo

-- Ajustes de inventario
INSERT INTO movimientos_inventario (producto_id, tipo_movimiento, cantidad, motivo, usuario_id, fecha_movimiento)
SELECT pr.id, 'AJUSTE', 5, 'Ajuste por inventario físico',
       (SELECT id FROM usuarios WHERE email = 'inventario@licorerabarbeer.com'),
       CURRENT_TIMESTAMP - INTERVAL '1 day'
FROM productos pr WHERE pr.nombre = 'Aguila Light 350ml';

INSERT INTO movimientos_inventario (producto_id, tipo_movimiento, cantidad, motivo, usuario_id, fecha_movimiento)
SELECT pr.id, 'AJUSTE', -3, 'Ajuste por inventario físico - faltantes',
       (SELECT id FROM usuarios WHERE email = 'inventario@licorerabarbeer.com'),
       CURRENT_TIMESTAMP - INTERVAL '1 day'
FROM productos pr WHERE pr.nombre = 'Poker 350ml';

-- Entradas por reposición
INSERT INTO movimientos_inventario (producto_id, tipo_movimiento, cantidad, motivo, usuario_id, fecha_movimiento)
SELECT pr.id, 'ENTRADA', 50, 'Reposición de stock',
       (SELECT id FROM usuarios WHERE email = 'admin@licorerabarbeer.com'),
       CURRENT_TIMESTAMP - INTERVAL '3 days'
FROM productos pr WHERE pr.nombre = 'Aguila Light 350ml';

INSERT INTO movimientos_inventario (producto_id, tipo_movimiento, cantidad, motivo, usuario_id, fecha_movimiento)
SELECT pr.id, 'ENTRADA', 30, 'Reposición de stock',
       (SELECT id FROM usuarios WHERE email = 'admin@licorerabarbeer.com'),
       CURRENT_TIMESTAMP - INTERVAL '5 days'
FROM productos pr WHERE pr.nombre = 'Club Colombia Dorada 330ml';

-- ============================================
-- FIN DE DATOS
-- ============================================

