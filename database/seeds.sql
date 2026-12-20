-- ============================================
-- SEEDS: FiXi 3D - Impresión 3D Personalizada
-- ============================================

-- 1. Categorías
INSERT INTO categorias (nombre) VALUES
  ('Letras y Nombres 3D'),
  ('Llaveros y Souvenirs'),
  ('Cuadros y Decoración'),
  ('Figuras y Chapatis');

-- 2. Productos (URLs de Unsplash relacionadas con 3D/impresión/colores)
INSERT INTO productos (nombre, precio, stock, categoria_id, imagen_url) VALUES
  ('Letra 3D Personalizada (Grande)', 15.00, 10, 1, 'https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?w=500'),
  ('Nombre en Cursiva 3D', 12.50, 15, 1, 'https://images.unsplash.com/photo-1513519245088-0e12902e5a38?w=500'),
  ('Llavero Pokémon 3D', 3.50, 40, 2, 'https://images.unsplash.com/photo-1613771404721-1f92d799e49f?w=500'),
  ('Llavero Personalizado con Nombre', 4.00, 30, 2, 'https://images.unsplash.com/photo-1544816155-12df9643f363?w=500'),
  ('Cuadro Decorativo Navideño 3D', 18.00, 8, 3, 'https://images.unsplash.com/photo-1512389142860-9c449e58a543?w=500'),
  ('Grinch Navideño 3D', 7.50, 20, 4, 'https://images.unsplash.com/photo-1543589077-47d81606c1bf?w=500'),
  ('Escudo Personalizado 3D', 6.00, 25, 4, 'https://images.unsplash.com/photo-1579783902614-a3fb3927b675?w=500'),
  ('Soporte para Celular 3D', 9.50, 12, 4, 'https://images.unsplash.com/photo-1586953208448-b95a79798f07?w=500');