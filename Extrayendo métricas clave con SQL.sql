-- Consulta 1 --

SELECT SUM(cantidad * precio_unitario) AS total_facturado FROM ventas;
SELECT COUNT(id_venta) AS cantidad_pedidos FROM ventas;
SELECT AVG (cantidad * precio_unitario) AS ticket_promedio FROM ventas;
SELECT MONTH(fecha_venta) AS mes FROM ventas GROUP BY MONTH(fecha_venta);

--Consulta 2-------------------------------------------------------------------
SELECT TOP 5 id_producto,
       SUM(cantidad) AS unidades_vendidas,
       SUM(cantidad * precio_unitario) AS total_facturado
FROM ventas
GROUP BY id_producto
ORDER BY total_facturado DESC;

--Consulta 3------------
SELECT id_cliente, COUNT(*) AS cantidad_pedidos, SUM (cantidad * precio_unitario) AS total_gastado
FROM ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1;

--Consulta 4--

SELECT id_producto, SUM(cantidad * precio_unitario) AS total_facturado FROM ventas GROUP BY id_producto;
WITH totales AS (
    SELECT
        id_producto,
        SUM(cantidad * precio_unitario) AS total_facturado
    FROM ventas
    GROUP BY id_producto
)
SELECT
    id_producto,
    total_facturado,
    CASE
        WHEN total_facturado > (SELECT AVG(total_facturado) FROM totales)
            THEN 'Por encima'
        ELSE 'Por debajo'
    END AS comparacion_promedio
FROM totales;


--HALLAZGOS 
-- El producto 1 genera 3600.00 de los 6444.00 totales (55.9%), con solo 3 unidades vendidas.
-- Más volumen no significa más facturación: el producto 2 es el que más unidades vendió (13), pero factura 364.00.
-- El producto 3 genera 1350.00 de los 6444.00 totales (20.9%) con 3 unidades vendidas.