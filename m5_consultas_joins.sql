-- ══════════════════════════════════════════
-- Pre-entrega N°5
-- Autor: Carmen Atauchi
-- ══════════════════════════════════════════


-- ── CONSULTA 1: INNER JOIN ──────────────────────────
-- Vista base del proyecto.
-- Combina ventas, clientes, productos y territorios para obtener:
-- fecha, cliente, segmento, región, producto, categoría, cantidad,
-- precio unitario, total de venta y canal.

SELECT 
    v.fecha AS Fecha, 
    c.nombre AS Nombre_Cliente,
    c.segmento AS Segmento,
    t.region AS Region,
    p.nombre_producto AS Nombre_Producto,
    p.categoria AS Categoria,
    v.cantidad AS Cantidad, 
    v.precio_unitario AS Precio_Unitario, 
    v.monto_total AS Total_Venta,
    'Presencial' AS Canal
FROM ventas_presencial AS v
INNER JOIN clientes AS c
    ON v.id_cliente = c.id_cliente
INNER JOIN productos AS p
    ON v.id_producto = p.id_producto
INNER JOIN territorios AS t
    ON v.id_territorio = t.id_territorio;


-- ── CONSULTA 2: LEFT JOIN ──────────────────────────
-- Clientes sin ventas.
-- Identifica clientes que no realizaron compras
-- ni en el canal online ni en el presencial.

SELECT 
    c.nombre AS Cliente,
    c.correo AS Email,
    c.fecha_registro AS Fecha_Registro
FROM clientes AS c
LEFT JOIN ventas_online AS vo
    ON c.id_cliente = vo.id_cliente
LEFT JOIN ventas_presencial AS vp
    ON c.id_cliente = vp.id_cliente
WHERE vo.id_venta IS NULL 
  AND vp.id_venta IS NULL;


-- ── CONSULTA 3: LEFT JOIN ──────────────────────────
-- Productos sin ventas.
-- Identifica productos que no registran ventas
-- ni online ni presenciales.

SELECT 
    p.nombre_producto AS Producto,
    p.categoria AS Categoria,
    p.precio AS Precio
FROM productos AS p
LEFT JOIN ventas_online AS vo
    ON p.id_producto = vo.id_producto
LEFT JOIN ventas_presencial AS vp
    ON p.id_producto = vp.id_producto
WHERE vo.id_venta IS NULL 
  AND vp.id_venta IS NULL;


-- ── CONSULTA 4: UNION ALL ──────────────────────────
-- Consolidado por canal.
-- Combina las ventas online y presenciales
-- y calcula el monto total por canal.

SELECT 
    canal, 
    SUM(monto_total) AS Total_por_canal
FROM (
    SELECT 
        monto_total, 
        'Online' AS canal
    FROM ventas_online

    UNION ALL 

    SELECT 
        monto_total, 
        'Presencial' AS canal
    FROM ventas_presencial
) AS ventas_consolidadas
GROUP BY canal;
