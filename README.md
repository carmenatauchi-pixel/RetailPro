[README.md](https://github.com/user-attachments/files/31700062/README.md)

# RetailPro 🛒📊

## Descripción del proyecto

**RetailPro** es el proyecto final del curso **Data Analytics de CoderHouse**, orientado al análisis del rendimiento comercial de una cadena minorista que opera tanto en canales de **venta presencial** como de **venta online**.

El objetivo del proyecto es integrar y analizar información proveniente de distintas fuentes de datos (ventas, clientes, productos y territorios) para generar una visión consolidada del negocio que permita responder preguntas de negocio como:

- ¿Cuáles son los productos y categorías con mejor desempeño por canal de venta?
- ¿Cómo se comportan las ventas según el territorio/zona geográfica?
- ¿Qué diferencias existen entre el comportamiento de compra de los clientes online vs. presencial?
- ¿Cuál es la evolución de las ventas a lo largo del tiempo?

Para lograrlo, se trabajó con un modelo de datos compuesto principalmente por las siguientes tablas:

| Tabla | Descripción |
|---|---|
| `ventas_presencial` | Registro de transacciones realizadas en tienda física |
| `ventas_online` | Registro de transacciones realizadas a través del canal digital |
| `clientes` | Información de los clientes (datos demográficos, segmento, etc.) |
| `productos` | Catálogo de productos (categoría, subcategoría, precio, etc.) |
| `territorios` | Información geográfica/territorial asociada a las ventas |

Sobre este modelo se construyeron consultas SQL que combinan ambos canales de venta mediante técnicas de `INNER JOIN`, `LEFT JOIN` y `UNION ALL`, permitiendo consolidar la información de ventas presenciales y online en vistas unificadas para su posterior análisis.

## Herramientas utilizadas

- **SQL Server (Microsoft SQL Server)** – motor de base de datos utilizado para el modelado, almacenamiento y consulta de los datos.
- **SQL Server Management Studio (SSMS)** – herramienta principal para la ejecución y prueba de los scripts SQL.
- **Power_Query¨** - utilizado para la transformación de datos dentro de PowerBI, herramienta de soporte para el manejo de data -- 1ER CAMBIO: Se agrego a Power Query dentro de las herramientas utilizadas
- **Power BI** – utilizado para la transformación de datos (Power Query) y la visualización de resultados. -- 2DO CAMBIO: Se estaba considerando a Excel como una herramienta de visualización, se mantuvo solo a PowerBi
- **Git / GitHub** – control de versiones y almacenamiento del repositorio del proyecto.

## Estructura del repositorio

```
RetailPro/
│
├── scripts/            # RetailPro
│   ├── m4_consultas_negocio.sql
│   ├── m5_consultas_joins.sql
│   ├── Pipeline_ETL_Atauchi_Carmen.pbix
│   └── Atauchi_Carmen_Checkpoint2.pbix
│
└── README.md
```
-- 3ER CAMBIO: Se ajustaron los nombres de los scripts dentro del repositorio de GitHub, con la finalidad de personalización del proyecto. Claude coloco nombres genéricos 

## Autora

Proyecto desarrollado por **Carmen** como parte del curso de **Data Analytics de CoderHouse**.
