CREATE TABLE IF NOT EXISTS categorias (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(80) NOT NULL UNIQUE,
    descripcion TEXT
);

CREATE TABLE IF NOT EXISTS productos (
    id SERIAL PRIMARY KEY,
    sku VARCHAR(40) NOT NULL UNIQUE,
    nombre VARCHAR(140) NOT NULL,
    categoria_id INT REFERENCES categorias(id) ON DELETE SET NULL,
    precio NUMERIC(12, 2) NOT NULL CHECK (precio >= 0),
    stock INT NOT NULL DEFAULT 0 CHECK (stock >= 0),
    disponible BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE IF NOT EXISTS clientes (
    id SERIAL PRIMARY KEY,
    nombre_completo VARCHAR(120) NOT NULL,
    correo VARCHAR(120) NOT NULL UNIQUE,
    ciudad VARCHAR(80) DEFAULT 'Pamplona',
    creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS pedidos (
    id SERIAL PRIMARY KEY,
    cliente_id INT REFERENCES clientes(id) ON DELETE CASCADE,
    producto_id INT REFERENCES productos(id) ON DELETE RESTRICT,
    cantidad INT NOT NULL CHECK (cantidad > 0),
    total NUMERIC(12, 2) NOT NULL CHECK (total >= 0),
    estado VARCHAR(30) DEFAULT 'Confirmado',
    creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO categorias (nombre, descripcion) VALUES
    ('Computadores', 'PCs gamer armados, torres y portatiles'),
    ('Componentes PC', 'Tarjetas graficas, procesadores, RAM y unidades SSD'),
    ('Perifericos', 'Monitores, teclados, ratones, audifonos y controles'),
    ('Membresias y Software', 'Codigos digitales, licencias y suscripciones como Xbox Game Pass')
ON CONFLICT (nombre) DO NOTHING;

INSERT INTO productos (sku, nombre, categoria_id, precio, stock, disponible) VALUES
    ('PG-GPU-4060', 'Tarjeta Grafica RTX 4060 8GB', 2, 1450000.00, 12, TRUE),
    ('PG-PC-RYZEN5', 'PC Gamer Ryzen 5 5600X + 16GB RAM + 1TB SSD', 1, 3200000.00, 6, TRUE),
    ('PG-PER-TECL', 'Teclado Mecanico RGB Switch Red', 3, 210000.00, 20, TRUE),
    ('PG-MEM-XGP3M', 'Membresia Xbox Game Pass Ultimate 3 Meses', 4, 135000.00, 50, TRUE)
ON CONFLICT (sku) DO NOTHING;

INSERT INTO clientes (nombre_completo, correo, ciudad) VALUES
    ('Carlos Mendoza', 'carlos.mendoza@ejemplo.com', 'Pamplona'),
    ('Sofia Ramirez', 'sofia.ramirez@ejemplo.com', 'Cucuta')
ON CONFLICT (correo) DO NOTHING;

INSERT INTO pedidos (cliente_id, producto_id, cantidad, total, estado) VALUES
    (1, 4, 1, 135000.00, 'Entregado'),
    (2, 3, 2, 420000.00, 'Confirmado');
