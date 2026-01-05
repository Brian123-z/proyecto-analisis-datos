#  Proyecto de Análisis de Datos

##  Descripción
Este proyecto consiste en un **pipeline básico de análisis de datos** que incluye:
- Carga de datos desde archivos CSV
- Limpieza y transformación de datos con **Python**
- Carga de datos en **MYSQL** (proceso ETL)
- Consultas SQL para análisis
- Preparación de datos para visualización (Power BI )

Es un proyecto práctico orientado a reforzar habilidades clave para un **Analista de Datos Junior**.

---

##  Tecnologías utilizadas
- **Python** (pandas, numpy, sqlalchemy)
- **MYSQL** (consultas, llaves primarias, tipos de datos)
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
├── mysql/
│   └── consultas.sql  
│
├── powerbi/
│   └── dashboard.pbix
│
└── README.md
│
│__ images/
   └── modelado de datos/dashboard final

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

## 🚀 Cómo ejecutar el proyecto

1. Clonar el repositorio:
```bash
git clone https://github.com/brian123-z/proyecto-analisis-datos.git

2. Crear entorno virtual e instalar dependencias:
```bash
pip install -r requirements.txt
```


3. Abrir el notebook:

4. Ir a la carpeta notebook/

5. Abrir extraccion_datos.ipynb con Jupyter Notebook o VS Code

6. Ver el dashboard:

7. Abrir el archivo .pbix ubicado en la carpeta powerbi/ usando Power BI Desktop

📌 Los archivos CSV utilizados se encuentran en la carpeta DATA/.

8. Crear entorno virtual e instalar dependencias:
```bash
pip install -r requirements.txt
```

9. Ejecutar el notebook ETL:
- Abrir `notebook/extraccion_datos.ipynb`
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
🌐 GitHub: https://github.com/Brian123-z

---

##  Notas
Proyecto educativo enfocado en práctica real de análisis de datos.

