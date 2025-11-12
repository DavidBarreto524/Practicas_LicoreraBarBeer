-- Script para crear las categorías
-- Ejecutar con: psql -U postgres -d licorerabarbeer -f crear_categorias.sql

INSERT INTO categorias (nombre, descripcion, activa) VALUES
('Cervezas', 'Variedad de cervezas nacionales e importadas', true),
('Licores', 'Licores de alta calidad', true),
('Vinos', 'Vinos tintos, blancos y espumosos', true),
('Whisky', 'Whisky nacional e importado', true),
('Ron', 'Ron de diferentes marcas y anejos', true),
('Vodka', 'Vodka premium', true),
('Tequila', 'Tequila 100% agave', true),
('Aperitivos', 'Aperitivos y digestivos', true)
ON CONFLICT (nombre) DO NOTHING;

SELECT * FROM categorias;
