-- Script de inicialización de la base de datos

-- 1. EXTENSIONES
-- Crear extensión para UUIDs si es necesaria
CREATE
EXTENSION IF NOT EXISTS "uuid-ossp";

-- 2. CREACIÓN DE TABLAS

-- Tabla de Países
CREATE TABLE IF NOT EXISTS countries
(
    code
    VARCHAR
(
    2
) PRIMARY KEY,
    name VARCHAR
(
    100
) NOT NULL
    );

-- Tabla de Usuarios
CREATE TABLE IF NOT EXISTS users
(
    id
    UUID
    PRIMARY
    KEY
    DEFAULT
    uuid_generate_v4
(
),
    full_name VARCHAR
(
    255
) NOT NULL,
    email VARCHAR
(
    255
) UNIQUE NOT NULL,
    password VARCHAR
(
    255
) NOT NULL,
    role VARCHAR
(
    50
) NOT NULL, -- Ej: 'ROLE_ADMIN', 'ROLE_USER'
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    is_active BOOLEAN DEFAULT TRUE,
    country_code VARCHAR
(
    2
) REFERENCES countries
(
    code
)
    );

-- Tabla de Productos
-- Nota: Asumiendo que 'product_status' es una columna de tipo VARCHAR
CREATE TABLE IF NOT EXISTS products
(
    id
    UUID
    PRIMARY
    KEY
    DEFAULT
    uuid_generate_v4
(
),
    name VARCHAR
(
    255
) NOT NULL,
    price NUMERIC
(
    10,
    2
) NOT NULL,
    product_status VARCHAR
(
    50
) NOT NULL,
    creation_date TIMESTAMP WITH TIME ZONE DEFAULT NOW()
    );

-- 3. INSERCIÓN DE DATOS (DUMMY DATA)

-- Insertar países de ejemplo
INSERT INTO countries (code, name)
VALUES ('ES', 'España'),
       ('FR', 'Francia'),
       ('DE', 'Alemania'),
       ('IT', 'Italia'),
       ('PT', 'Portugal'),
       ('UK', 'Reino Unido'),
       ('US', 'Estados Unidos'),
       ('MX', 'México') ON CONFLICT (code) DO NOTHING;

-- Insertar usuario administrador (password: Admin123)
-- La contraseña está encriptada con BCrypt
INSERT INTO users (full_name, email, password, role, created_at, is_active, country_code)
VALUES ('Administrator', 'admin@example.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
        'ROLE_ADMIN', NOW(), true, 'ES') ON CONFLICT (email) DO NOTHING;

-- Insertar usuario normal de ejemplo (password: User123)
INSERT INTO users (full_name, email, password, role, created_at, is_active, country_code)
VALUES ('John Doe', 'user@example.com', '$2a$10$DOwnh/eh14rB8uKlDL2LnOqTcN/0B8q9fQ8OKvYzj..F7dxL0w.n2', 'ROLE_USER',
        NOW(), true, 'US') ON CONFLICT (email) DO NOTHING;

-- Insertar productos de ejemplo
INSERT INTO products (name, price, product_status, creation_date)
VALUES ('Laptop Dell XPS 15', 1299.99, 'AVAILABLE', NOW()),
       ('iPhone 15 Pro', 1199.99, 'AVAILABLE', NOW()),
       ('Samsung Galaxy S24', 999.99, 'AVAILABLE', NOW()),
       ('Sony WH-1000XM5 Headphones', 399.99, 'AVAILABLE', NOW()),
       ('Apple Watch Series 9', 499.99, 'AVAILABLE', NOW()),
       ('iPad Air', 699.99, 'AVAILABLE', NOW()),
       ('Microsoft Surface Pro 9', 1099.99, 'AVAILABLE', NOW()),
       ('Nintendo Switch OLED', 349.99, 'AVAILABLE', NOW()),
       ('PlayStation 5', 499.99, 'DISCONTINUED', NOW()),
       ('Xbox Series X', 499.99, 'DISCONTINUED', NOW());