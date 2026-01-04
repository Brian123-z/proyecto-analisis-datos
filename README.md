#  Proyecto de Análisis de Datos

##  Descripción
Este proyecto consiste en un **pipeline básico de análisis de datos** que incluye:
- Carga de datos desde archivos CSV
- Limpieza y transformación de datos con **Python**
- Carga de datos en **SQL** (proceso ETL)
- Consultas SQL para análisis
- Preparación de datos para visualización (Power BI )

Es un proyecto práctico orientado a reforzar habilidades clave para un **Analista de Datos Junior**.

---

##  Tecnologías utilizadas
- **Python** (pandas, numpy, sqlalchemy)
- **SQL** (consultas, llaves primarias, tipos de datos)
- **Jupyter Notebook**
- **power BI**
- **Git & GitHub**

---

## 📂 Estructura del proyecto
PROYECTO_ANALISIS_DATOS/
│
├── DATA/
│   ├── categorias.csv
│   ├── clientes.csv
│   ├── metodos_pago.csv
│   ├── productos.csv
│   └── ventas.csv
│
├── notebook/
│   └── extraccion_datos.ipynb
│
├── pgsql/
│   └── consultas.sql  
│
├── powerbi/
│   └── dashboard.pbix
│
└── README.md


##  Proceso ETL
1. **Extract**: Lectura de archivos CSV
2. **Transform**:
   - Normalización de nombres de columnas
   - Conversión de fechas
   - Eliminación de duplicados
   - Validación de claves primarias
3. **Load**:
   - Inserción de datos en base de datos SQL

---

##  Cómo ejecutar el proyecto
1. Clonar el repositorio:
```bash
git clone https://github.com/tu-usuario/tu-repositorio.git
```

2. Crear entorno virtual e instalar dependencias:
```bash
pip install -r requirements.txt
```

3. Ejecutar el notebook ETL:
- Abrir `notebooks/etl_process.ipynb`
- Ejecutar las celdas en orden

---

##  Resultados
- Base de datos limpia y estructurada
- Tablas listas para análisis y visualización
- Consultas SQL reutilizables

---

##  Próximos pasos
- Automatizar el ETL


---

##  Autor
**Brian Zabala**  
📍 Analista de Datos Junior  
🌐 GitHub: https://github.com/tu-usuario

---

##  Notas
Proyecto educativo enfocado en práctica real de análisis de datos.

