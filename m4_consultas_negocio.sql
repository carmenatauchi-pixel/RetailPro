-- ══════════════════════════════════════════
-- Pre-entrega N°4
-- Autor: Carmen Atauchi
-- ══════════════════════════════════════════
-- ── CONSULTA 1: RESUMEN EJECUTIVO MENSUAL ──────────────────────────

SELECT 
	MONTH(fecha_venta) AS mes,
	SUM (cantidad * precio_unitario) AS total_facturado,
	COUNT(id_venta) AS cantidad_total, 
	AVG(cantidad * precio_unitario) AS ticket_promedio
FROM ventas
GROUP BY MONTH(fecha_venta);

-- ── CONSULTA 2: RANKING PRODUCTOS ──────────────────────────

SELECT TOP 5
	id_producto as codigo_producto,
	SUM (cantidad) AS cantidad_total,
	SUM (cantidad * precio_unitario) AS total_facturado
FROM ventas
GROUP BY id_producto
ORDER BY total_facturado DESC;

-- ── CONSULTA 3: CLIENTES RECURRENTES ──────────────────────────

SELECT 
	id_cliente AS cliente, 
	COUNT(id_venta) AS cantidad_total,
	SUM (cantidad * precio_unitario) AS total_facturado
FROM ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1

-- ── CONSULTA 4:  MESES POR ENCIMA/POR DEBAJO DEL PROMEDIO ──────────────────────────


USE  Ventas_Tech_DB;

WITH ventas_mensuales AS (
    SELECT 
        MONTH (fecha_venta) AS mes, 
        SUM (cantidad * precio_unitario) AS total_facturado
    FROM ventas
    GROUP BY MONTH(fecha_venta)
)
SELECT 
    mes, 
    total_facturado,
    CASE
        WHEN total_facturado >=(SELECT AVG(total_facturado) FROM ventas_mensuales) THEN 'Por encima'
        ELSE 'Por debajo' 
    END AS evaluacion_promedio
FROM ventas_mensuales
ORDER BY mes;


-- ── HALLAZGOS DEL ANÁLISIS ─────────────────────────────────────────
-- 1. En la base de datos solo hay información de Marzo. Para este mes se tiene: 10 pedidos generados, con 6,440.00 facturados, un ticket promedio de 6,44.40 
-- 2. El top 5 de productos se arma según: 1 - 3 - 5 - 6 - 2. Siendo el producto 1 el de mayor facturación con 3,600.00 y 3 unidades vendidas. 
-- 3. Los clientes 1 - 2 - 3 - 4 - 5 tienen más de un pedido realizado. Asimismo, el cliente 1 tiene la mayor facturacion, 2,640.00
-- 4. El mes 3 se encuentra con una facturación por encima del promedio

