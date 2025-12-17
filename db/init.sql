-- 1. Crear la tabla de usuarios (ejemplo básico)
CREATE TABLE IF NOT EXISTS usuarios (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Crear la tabla de citas (el corazón de tu proyecto)
CREATE TABLE IF NOT EXISTS citas (
    id SERIAL PRIMARY KEY,
    usuario_id INTEGER REFERENCES usuarios(id),
    fecha_cita TIMESTAMP NOT NULL,
    motivo TEXT,
    estado VARCHAR(20) DEFAULT 'pendiente',
    creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 3. Insertar datos de prueba (opcional, pero ayuda al Dev a probar)
INSERT INTO usuarios (nombre, email) VALUES 
('Usuario Prueba', 'prueba@ejemplo.com');

INSERT INTO citas (usuario_id, fecha_cita, motivo) VALUES 
(1, '2023-12-01 10:00:00', 'Consulta inicial de revisión');