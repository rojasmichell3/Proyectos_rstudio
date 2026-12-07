PRÁCTICA CALIFICADA – SISTEMATIZACIÓN Y MÉTODOS ESTADÍSTICOS

1. Datos generales

- Estudiante: [Rojas Pacheco Michelle Veronica]
- Asignatura: Sistematización y Métodos Estadísticos
- Ciclo: IV
- Semestre: 2026-II
- Modalidad de trabajo: Individual

2. Propósito del trabajo

El propósito de esta práctica es analizar si existe una relación entre las horas semanales de práctica con R y el puntaje obtenido en una evaluación de estadística, utilizando datos simulados de 11 estudiantes.

3. Procedencia de los datos

Los datos utilizados son simulados y fueron proporcionados en la práctica calificada. La base contiene tres variables: identificador del estudiante, horas semanales de práctica y puntaje obtenido en la evaluación.

4. Estructura del proyecto

El proyecto está organizado de la siguiente manera:

- "datos/practica.csv": contiene la base de datos original.
- "analisis.R": contiene el código utilizado para realizar el análisis.
- "resultados/resumen.csv": presenta la media y desviación estándar.
- "resultados/dispersion.png": contiene el gráfico de dispersión.
- "resultados/correlacion.txt": presenta los resultados de la correlación de Pearson.
- "resultados/sesion.txt": registra la información de la sesión de R.
- ".gitignore": evita incluir archivos locales y resultados generados.
- ".Rproj": archivo del proyecto de RStudio.

5. Manejo de datos faltantes

Se recibieron 11 registros. Sin embargo, el registro E11 presenta un valor faltante en la variable puntaje, por lo que fue excluido del análisis al utilizar únicamente pares completos. Finalmente, se analizaron 10 registros.

6. Procedimiento de análisis

Se importó la base de datos mediante una ruta relativa y se verificaron los identificadores, las columnas y los rangos de las variables. Después, se calcularon la media y la desviación estándar muestral. También se elaboró un gráfico de dispersión y se aplicó la prueba bilateral de correlación de Pearson, utilizando un nivel de significancia de 0,05.

7. Reproducibilidad

Para reproducir el análisis se debe descargar o clonar el repositorio, abrir el proyecto desde su archivo ".Rproj" y ejecutar el siguiente comando en RStudio:

"source("analisis.R")"

La carpeta resultados/ no se incluye directamente en el repositorio porque está indicada en el archivo .gitignore. Sus archivos se generan automáticamente al ejecutar el script analisis.R.
El script genera automáticamente los cuatro archivos de resultados y registra la información de la sesión utilizada.

8. Respuestas individuales

Autora: [Rojas Pacheco Michelle Veronica]

Pregunta 1. ¿Qué información permite repetir el análisis con los mismos datos y qué habría que hacer para estudiar la misma pregunta con datos nuevos?

Para repetir el análisis se necesita conservar la base de datos original, el script de R, la estructura del proyecto, los requisitos utilizados y las instrucciones para ejecutarlo. Para estudiar la misma pregunta con datos nuevos, sería necesario recolectar información de otros estudiantes, organizarla con las mismas variables y ejecutar nuevamente el análisis.

Pregunta 2. ¿Qué diferencia hay entre un commit y un pull request, y cómo ayuda la revisión a detectar un problema concreto de reproducibilidad?

Un commit guarda los cambios realizados en el proyecto, mientras que un pull request permite proponer cambios para que sean revisados antes de incorporarlos a la rama principal. La revisión ayuda a detectar errores, como una ruta incorrecta para importar los datos, que impediría ejecutar el análisis desde una copia nueva del repositorio.

9. Registro del trabajo individual

- Modalidad: Individual.
- Autora: [Rojas Pacheco Michelle Veronica].
- Repositorio: [https://github.com/rojasmichell3/Proyectos_rstudio].
- Rama de trabajo: [main].
- Commit de análisis: [5bbeeb25162df1a0ff0c840c2e325c45fe29e715].
- Commit final entregado: [a1feb4e0a74eefbc757d314665ef30a2e4dbf648].
- Verificación de reproducibilidad: [Se clonó el repositorio en una nueva carpeta llamada Prueba_reproducibilidad, se ejecutó el archivo analisis.R y se generaron correctamente los cuatro archivos de resultados.].

Organización del trabajo individual

El proyecto se desarrolló de manera individual. Se creó una rama independiente para registrar mejoras en la documentación y mantener organizado el historial de cambios. Los cambios realizados se guardan mediante commits para facilitar el seguimiento del trabajo.
