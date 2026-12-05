# MiniStore — Práctica de Outer JOINs

## Cómo ejecutar
Motor utilizado: SQL Server, mediante SSMS.

1. Ejecutar `schema.sql` para crear la base MiniStore_DB y cargar los datos. Este archivo reemplaza las tablas de la práctica.
2. Ejecutar `soluciones.sql` para ver las tres consultas completas y sus filtros de registros sin coincidencia.

## ¿Por qué usar LEFT JOIN y no INNER JOIN?
LEFT JOIN conserva todos los productos del catálogo, aunque no tengan ventas. Los productos 108 y 109 aparecen con NULL en las columnas de ventas. Con INNER JOIN se perderían esos productos porque solo devuelve coincidencias.

## ¿Por qué usar RIGHT JOIN?
En mi consulta, productos está a la izquierda y ventas a la derecha. RIGHT JOIN conserva todas las ventas, incluso las que no tienen un producto en el catálogo. Así se detecta la venta 10, cuyo producto_id es 999.

## ¿Qué representan los NULL?
En la consulta 1, venta_id es NULL para los productos 108 y 109 porque no tienen ventas asociadas.

En la consulta 2, producto_id de la tabla productos es NULL para la venta 10 porque el producto 999 no existe en el catálogo. El identificador 999 sigue apareciendo en la columna proveniente de ventas.

Estos NULL indican falta de coincidencia entre las tablas; no significan cero.

## ¿Cuándo usar FULL OUTER JOIN?
Lo usaría en una auditoría para comparar el catálogo con las ventas sin perder registros de ninguno de los dos lados. Permite detectar tanto productos nunca vendidos como ventas con productos inexistentes.

## Resultados
- LEFT JOIN: 11 filas, que incluyen los 9 productos. Algunos se repiten porque tienen varias ventas.
- RIGHT JOIN: 10 filas, una por cada venta.
- FULL OUTER JOIN: 12 filas.
- Filtro de productos sin ventas: 2 filas, productos 108 y 109.
- Filtro de ventas sin producto: 1 fila, venta 10 con producto 999.
- Filtro de todos los casos sin coincidencia: 3 filas.