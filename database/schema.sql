-- ============================================
-- BASE DE DATOS: tienda_dw2
-- Proyecto Final DW2 - E-commerce
-- ============================================

DROP TABLE IF EXISTS detalle_pedido CASCADE;
DROP TABLE IF EXISTS pedidos CASCADE;
DROP TABLE IF EXISTS productos CASCADE;
DROP TABLE IF EXISTS clientes CASCADE;
DROP TABLE IF EXISTS categorias CASCADE;

-- CATEGORIAS
CREATE TABLE categorias (
    id      SERIAL PRIMARY KEY,
    nombre  VARCHAR(100) NOT NULL,
    activo  BOOLEAN NOT NULL DEFAULT true
);

-- PRODUCTOS
CREATE TABLE productos (
    id            SERIAL PRIMARY KEY,
    nombre        VARCHAR(150) NOT NULL,
    precio        NUMERIC(10,2) NOT NULL CHECK (precio >= 0),
    stock         INTEGER NOT NULL DEFAULT 0 CHECK (stock >= 0),
    categoria_id  INTEGER NOT NULL REFERENCES categorias(id),
    imagen_url    TEXT,
    activo        BOOLEAN NOT NULL DEFAULT true
);

-- CLIENTES
CREATE TABLE clientes (
    id         SERIAL PRIMARY KEY,
    nombre     VARCHAR(100) NOT NULL,
    email      VARCHAR(150) NOT NULL UNIQUE,
    password   VARCHAR(255) NOT NULL,
    rol        VARCHAR(20) NOT NULL DEFAULT 'cliente',
    activo     BOOLEAN NOT NULL DEFAULT true,
    creado_en  TIMESTAMP NOT NULL DEFAULT NOW()
);

-- PEDIDOS
CREATE TABLE pedidos (
    id            SERIAL PRIMARY KEY,
    cliente_id    INTEGER NOT NULL REFERENCES clientes(id),
    fecha         TIMESTAMP NOT NULL DEFAULT NOW(),
    estado        VARCHAR(20) NOT NULL DEFAULT 'pendiente',
    total         NUMERIC(10,2) NOT NULL DEFAULT 0,
    codigo        VARCHAR(40) UNIQUE,
    entregado_en  TIMESTAMP
);

-- DETALLE_PEDIDO
CREATE TABLE detalle_pedido (
    id               SERIAL PRIMARY KEY,
    pedido_id        INTEGER NOT NULL REFERENCES pedidos(id) ON DELETE CASCADE,
    producto_id      INTEGER NOT NULL REFERENCES productos(id),
    cantidad         INTEGER NOT NULL CHECK (cantidad > 0),
    precio_unitario  NUMERIC(10,2) NOT NULL,
    subtotal         NUMERIC(10,2) NOT NULL
);