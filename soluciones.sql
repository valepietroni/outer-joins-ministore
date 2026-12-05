-- MiniStore — Soluciones con Outer JOINs
-- Autor: Valentina Pietroni
-- Fecha: 2026-12-05

USE MiniStore_DB;
GO

-- Consulta 1: Todos los productos y sus ventas
SELECT p.producto_id,
       p.nombre,
       v.venta_id,
       v.cantidad
FROM dbo.productos AS p
LEFT JOIN dbo.ventas AS v
    ON p.producto_id = v.producto_id
ORDER BY p.producto_id, v.venta_id;

-- Consulta 2: Todas las ventas, incluso sin producto en el catálogo
SELECT v.venta_id,
       v.producto_id AS producto_id_venta,
       p.producto_id AS producto_id_catalogo,
       p.nombre,
       v.cantidad
FROM dbo.productos AS p
RIGHT JOIN dbo.ventas AS v
    ON p.producto_id = v.producto_id
ORDER BY v.venta_id;

-- Consulta 3: Auditoría completa de productos y ventas
SELECT p.producto_id AS producto_id_catalogo,
       p.nombre,
       v.venta_id,
       v.producto_id AS producto_id_venta,
       v.cantidad
FROM dbo.productos AS p
FULL OUTER JOIN dbo.ventas AS v
    ON p.producto_id = v.producto_id
ORDER BY COALESCE(p.producto_id, v.producto_id), v.venta_id;

-- Filtro 1: Productos sin ventas
SELECT p.producto_id, p.nombre
FROM dbo.productos AS p
LEFT JOIN dbo.ventas AS v
    ON p.producto_id = v.producto_id
WHERE v.venta_id IS NULL;

-- Filtro 2: Ventas sin producto en el catálogo
SELECT v.venta_id, v.producto_id, v.cantidad
FROM dbo.productos AS p
RIGHT JOIN dbo.ventas AS v
    ON p.producto_id = v.producto_id
WHERE p.producto_id IS NULL;

-- Filtro 3: Todos los casos sin coincidencia
SELECT p.producto_id AS producto_id_catalogo,
       p.nombre,
       v.venta_id,
       v.producto_id AS producto_id_venta
FROM dbo.productos AS p
FULL OUTER JOIN dbo.ventas AS v
    ON p.producto_id = v.producto_id
WHERE v.venta_id IS NULL
   OR p.producto_id IS NULL;

