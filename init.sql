-- Crear base de datos
CREATE DATABASE viajes_db;
GO

-- Usar la base de datos
USE viajes_db;
GO

-- Crear tabla reservas
CREATE TABLE reservas (
    id BIGINT PRIMARY KEY IDENTITY(1,1),
    nombre_cliente VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    destino VARCHAR(100) NOT NULL,
    fecha_viaje DATE NOT NULL,
    fecha_regreso DATE NOT NULL,
    num_personas INT NOT NULL DEFAULT 1,
    precio_total DECIMAL(10, 2) NOT NULL,
    estado VARCHAR(20) NOT NULL DEFAULT 'Pendiente',
    created_at DATETIME DEFAULT GETDATE()
);
GO

-- Crear índice para búsquedas frecuentes
CREATE INDEX idx_email ON reservas(email);
CREATE INDEX idx_estado ON reservas(estado);
GO

-- Insertar datos de prueba
INSERT INTO reservas (nombre_cliente, email, destino, fecha_viaje, fecha_regreso, num_personas, precio_total, estado)
VALUES 
    ('Juan Pérez', 'juan@example.com', 'Machu Picchu', '2026-05-15', '2026-05-20', 2, 5000.00, 'Confirmado'),
    ('María García', 'maria@example.com', 'Cusco', '2026-06-01', '2026-06-05', 1, 3500.00, 'Pendiente'),
    ('Carlos López', 'carlos@example.com', 'Arequipa', '2026-07-10', '2026-07-15', 4, 8000.00, 'Cancelado');
GO

-- Verificar que se creó correctamente
SELECT COUNT(*) AS total_reservas FROM reservas;
GO
