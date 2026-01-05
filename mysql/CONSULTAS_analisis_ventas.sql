# SELECCIONAMOS LA BASE DE DATOS QUE USAREMOS 

USE ANALISIS_VENTAS;

#VEMOS TODAS LAS TABLAS DE ESA BASE DE DATOS

SHOW TABLES;

#VEMOS LAS ESTRUCTURA DE CADA TABLA

DESCRIBE CATEGORIAS;
DESCRIBE CLIENTES;
DESCRIBE METODOS_PAGO;
DESCRIBE PRODUCTOS;
DESCRIBE VENTAS;

#VER LAS PRIMERAS FILAS DE CADA TABLA

SELECT * FROM CATEGORIAS LIMIT 5 ;
SELECT * FROM CLIENTES LIMIT 5 ;
SELECT * FROM METODOS_PAGO LIMIT 5 ;
SELECT * FROM PRODUCTOS LIMIT 5 ;
SELECT * FROM VENTAS LIMIT 5 ;

# CONTAR EN NUMERO DE REGISTRO DE CADA TABLA INDISPENSABLE ESTO SIRVE PARA UNA AUDITORIA DE DATOS 

SELECT 'CATEGORIAS' AS TABLA, COUNT(*) AS TOTAL FROM CATEGORIAS
UNION ALL 
SELECT 'CLIENTES', COUNT(*) FROM CLIENTES
UNION ALL
SELECT 'METODOS_PAGO', COUNT(*) FROM METODOS_PAGO
UNION ALL 
SELECT 'PRODUCTOS', COUNT(*) FROM PRODUCTOS
UNION ALL 
SELECT 'VENTAS', COUNT(*) FROM VENTAS;

# ver los diferentes tipos de productos y su cantidad (agrupa y muestra qué tipo de producto tiene más registros)

SELECT 
    c.categoria,
    COUNT(p.id_producto) AS total_productos,
    ROUND(
        COUNT(p.id_producto) * 100.0 / 
        (SELECT COUNT(*) FROM productos),
        2
    ) AS porcentaje
FROM productos p
JOIN categorias c 
    ON p.id_categoria = c.id_categoria
GROUP BY c.categoria
ORDER BY total_productos DESC;

#total vendido por producto y región

SELECT 
    c.region,
    p.nombre_producto,
    SUM(v.cantidad) AS total_vendido
FROM ventas v
JOIN clientes c 
    ON v.id_cliente = c.id_cliente
JOIN productos p 
    ON v.id_producto = p.id_producto
GROUP BY c.region, p.nombre_producto;

# top 6 productos mas vendidos ....

select p.nombre_producto, sum(v.cantidad) as total_vendido
from ventas v
join productos p ON v.id_producto = p.id_producto
group by p.nombre_producto
order by total_vendido desc
limit 6;

# la misma consulta ´pero mejorada con dinero vendido

SELECT 
    p.nombre_producto,
    SUM(v.cantidad) AS total_unidades_vendidas,
    SUM(v.cantidad * p.precio_unitario) AS total_dinero_vendido
FROM ventas v
JOIN productos p 
    ON v.id_producto = p.id_producto
GROUP BY p.nombre_producto
ORDER BY total_unidades_vendidas DESC
LIMIT 6;

#que region genera mas dinero #✔ Muy usada en reportes ejecutivos

    
SELECT 
    c.region,
    ROUND(SUM(v.cantidad * p.precio_unitario), 2) AS total_ingresos
FROM ventas v
JOIN clientes c 
    ON v.id_cliente = c.id_cliente
JOIN productos p 
    ON v.id_producto = p.id_producto
GROUP BY c.region
ORDER BY total_ingresos DESC;

#¿Cómo prefieren pagar los clientes?

SELECT 
    mp.metodo,
    COUNT(*) AS total_transacciones,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM ventas),
        2
    ) AS porcentaje
FROM ventas v
JOIN metodos_pago mp 
    ON v.id_metodo = mp.id_metodo
GROUP BY mp.metodo
ORDER BY total_transacciones DESC;

# ventas por mes tendencia # ¿Cómo evolucionan las ventas en el tiempo?

SELECT 
    YEAR(v.fecha) AS año,
    MONTH(v.fecha) AS mes,
    COUNT(*) AS total_ventas,
    ROUND(SUM(v.cantidad * p.precio_unitario), 2) AS total_ingresos
FROM ventas v
JOIN productos p 
    ON v.id_producto = p.id_producto
GROUP BY año, mes
ORDER BY año, mes;

#top clientes # ¿Quiénes son los clientes más valiosos?

SELECT 
    c.id_cliente,
    CONCAT(c.nombre, ' ', c.apellido) AS cliente,
    ROUND(SUM(v.cantidad * p.precio_unitario), 2) AS total_gastado
FROM ventas v
JOIN clientes c 
    ON v.id_cliente = c.id_cliente
JOIN productos p 
    ON v.id_producto = p.id_producto
GROUP BY c.id_cliente, cliente
ORDER BY total_gastado DESC
LIMIT 5;

#¿Qué productos corren riesgo de quedarse sin stock?

SELECT 
    p.nombre_producto,
    p.stock,
    SUM(v.cantidad) AS total_vendido
FROM ventas v
JOIN productos p 
    ON v.id_producto = p.id_producto
GROUP BY p.id_producto, p.nombre_producto, p.stock
ORDER BY total_vendido DESC;

#Esto te va a devolver los productos con ventas altas pero stock aún manejable, útil para análisis.

SELECT 
    p.nombre_producto,
    SUM(v.cantidad) AS total_vendido,
    p.stock
FROM ventas v
JOIN productos p ON v.id_producto = p.id_producto
GROUP BY p.nombre_producto, p.stock
HAVING total_vendido > 220   -- dentro de tu rango real
   AND p.stock < 5000        -- también dentro del rango
ORDER BY total_vendido DESC;

#finalizamos las consultas para luego pasar a power bi #

















