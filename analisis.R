# PRACTICA CALIFICADA
# Analisis de horas de practica y puntaje
# ==========================================

# 1. Buscar e importar la base de datos

if (file.exists("datos/practica.csv")) {
  ruta <- "datos/practica.csv"
} else if (file.exists("Datos/Practica.csv")) {
  ruta <- "Datos/Practica.csv"
} else {
  stop("No se encuentra el archivo practica.csv")
}

datos <- read.csv(ruta, na.strings = c("", "NA"))

# 2. Verificar los datos

cat("Registros recibidos:", nrow(datos), "\n")

if (!all(c("id", "horas", "puntaje") %in% names(datos))) {
  stop("La base de datos no tiene las columnas esperadas.")
}

if (anyDuplicated(datos$id)) {
  stop("Hay identificadores duplicados.")
}

if (any(datos$horas < 0, na.rm = TRUE)) {
  stop("Hay horas negativas.")
}

if (any(datos$puntaje < 0 | datos$puntaje > 20, na.rm = TRUE)) {
  stop("Hay puntajes fuera del rango de 0 a 20.")
}

# 3. Identificar datos completos y faltantes

completos <- complete.cases(datos[, c("horas", "puntaje")])
datos_analisis <- datos[completos, ]

excluidos <- datos$id[!completos]

cat("Registros analizados:", nrow(datos_analisis), "\n")
cat("Registros excluidos:", length(excluidos), "\n")
cat("Identificador excluido:", excluidos, "\n")

# 4. Calcular media y desviacion estandar

resumen <- data.frame(
  variable = c("horas", "puntaje"),
  media = c(
    mean(datos_analisis$horas),
    mean(datos_analisis$puntaje)
  ),
  desviacion_estandar = c(
    sd(datos_analisis$horas),
    sd(datos_analisis$puntaje)
  )
)

# 5. Crear carpeta de resultados

if (!dir.exists("resultados")) {
  dir.create("resultados")
}

write.csv(
  resumen,
  "resultados/resumen.csv",
  row.names = FALSE
)

# 6. Crear grafico de dispersion

png("resultados/dispersion.png",
    width = 900, height = 700)

plot(
  datos_analisis$horas,
  datos_analisis$puntaje,
  main = "Horas de practica y puntaje",
  xlab = "Horas semanales de practica",
  ylab = "Puntaje de evaluacion",
  pch = 19
)

dev.off()

# 7. Correlacion de Pearson bilateral

prueba <- cor.test(
  datos_analisis$horas,
  datos_analisis$puntaje,
  method = "pearson",
  alternative = "two.sided",
  conf.level = 0.95
)

# 8. Guardar resultados de correlacion

resultado_texto <- capture.output({
  cat("CORRELACION DE PEARSON\n\n")
  cat("Registros recibidos:", nrow(datos), "\n")
  cat("Registros analizados:", nrow(datos_analisis), "\n")
  cat("Registros excluidos:", length(excluidos), "\n")
  cat("Identificador excluido:", excluidos, "\n\n")
  cat("n =", nrow(datos_analisis), "\n")
  cat("r =", unname(prueba$estimate), "\n")
  cat("Valor p =", prueba$p.value, "\n")
  cat("Intervalo de confianza del 95%:\n")
  print(prueba$conf.int)
  cat("\n")
  cat("Decision con alfa = 0.05:\n")
  
  if (prueba$p.value < 0.05) {
    cat("Se rechaza la hipotesis nula.\n")
  } else {
    cat("No se rechaza la hipotesis nula.\n")
  }
  
  cat("\nInterpretacion:\n")
  if (prueba$estimate > 0) {
    cat("La relacion observada es positiva.\n")
  } else {
    cat("La relacion observada es negativa.\n")
  }
  
  if (abs(prueba$estimate) < 0.30) {
    cat("La magnitud de la correlacion es debil.\n")
  } else if (abs(prueba$estimate) < 0.70) {
    cat("La magnitud de la correlacion es moderada.\n")
  } else {
    cat("La magnitud de la correlacion es fuerte.\n")
  }
  
  cat("\nLa correlacion no demuestra causalidad.\n")
})

writeLines(
  resultado_texto,
  "resultados/correlacion.txt"
)

# 9. Guardar informacion de la sesion

writeLines(
  capture.output(sessionInfo()),
  "resultados/sesion.txt"
)

# 10. Mostrar resumen en pantalla

print(resumen)
print(prueba)

cat("\nAnalisis terminado correctamente.\n")