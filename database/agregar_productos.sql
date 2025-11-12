-- Script para agregar productos nuevos a la Licorera Bar Beer
-- Ejecuta este archivo con: psql -U postgres -d licorerabarbeer -f agregar_productos.sql

-- ============================================
-- PRODUCTOS ADICIONALES - EJEMPLOS
-- ============================================

-- Más cervezas
INSERT INTO productos (nombre, descripcion, precio, stock, stock_minimo, categoria_id, imagen_url, activo) VALUES
('Poker Roja 350ml', 'Cerveza colombiana tradicional roja', 2800.00, 100, 20, 1, NULL, true),
('BBC Chapinero 330ml', 'Cerveza artesanal colombiana', 6000.00, 40, 10, 1, NULL, true),
('BBC Monserrate 330ml', 'Cerveza artesanal colombiana', 6000.00, 40, 10, 1, NULL, true);

-- Más licores
INSERT INTO productos (nombre, descripcion, precio, stock, stock_minimo, categoria_id, imagen_url, activo) VALUES
('Malibu 750ml', 'Licor de coco', 70000.00, 20, 5, 2, NULL, true),
('Triple Sec 750ml', 'Licor de naranja', 45000.00, 18, 5, 2, NULL, true);

-- Más vinos
INSERT INTO productos (nombre, descripcion, precio, stock, stock_minimo, categoria_id, imagen_url, activo) VALUES
('Vino Tinto Trivento 750ml', 'Vino tinto argentino', 35000.00, 30, 8, 3, NULL, true),
('Vino Blanco Santa Carolina 750ml', 'Vino blanco chileno', 30000.00, 25, 8, 3, NULL, true);

-- Más whiskys
INSERT INTO productos (nombre, descripcion, precio, stock, stock_minimo, categoria_id, imagen_url, activo) VALUES
('Something Special 750ml', 'Whisky escocés', 75000.00, 15, 5, 4, NULL, true),
('Ballantines 750ml', 'Whisky escocés', 80000.00, 18, 5, 4, NULL, true);

-- Más rones
INSERT INTO productos (nombre, descripcion, precio, stock, stock_minimo, categoria_id, imagen_url, activo) VALUES
('Ron Viejo de Caldas 750ml', 'Ron colombiano tradicional', 30000.00, 35, 10, 5, NULL, true),
('Ron Havana Club 3 años 750ml', 'Ron cubano', 50000.00, 25, 8, 5, NULL, true);

-- Más vodkas
INSERT INTO productos (nombre, descripcion, precio, stock, stock_minimo, categoria_id, imagen_url, activo) VALUES
('Vodka Skyy 750ml', 'Vodka americano', 50000.00, 25, 8, 6, NULL, true),
('Vodka Eristoff 750ml', 'Vodka premium', 48000.00, 22, 8, 6, NULL, true);

-- Más tequilas
INSERT INTO productos (nombre, descripcion, precio, stock, stock_minimo, categoria_id, imagen_url, activo) VALUES
('Tequila Olmeca Reposado 750ml', 'Tequila mexicano', 85000.00, 20, 5, 7, NULL, true),
('Tequila 1800 Blanco 750ml', 'Tequila mexicano premium', 140000.00, 12, 3, 7, NULL, true);

-- Más aperitivos
INSERT INTO productos (nombre, descripcion, precio, stock, stock_minimo, categoria_id, imagen_url, activo) VALUES
('Pernod 750ml', 'Aperitivo francés', 70000.00, 15, 5, 8, NULL, true),
('Ouzo 750ml', 'Aperitivo griego', 65000.00, 12, 5, 8, NULL, true);
