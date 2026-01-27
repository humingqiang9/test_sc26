# Función para calcular la desviación estándar y guardarla en un archivo con nombre aleatorio
calcular_std_y_guardar <- function(datos, directorio = ".") {
  # Validar que los datos sean numéricos
  if (!is.numeric(datos)) {
    stop("Los datos deben ser numéricos")
  }
  
  # Calcular la desviación estándar
  desviacion_std <- sd(datos)
  
  # Generar nombre de archivo aleatorio
  nombre_archivo <- paste0(sample(c(letters, LETTERS, 0:9), 10, replace = TRUE), collapse = "")
  nombre_archivo <- paste0(nombre_archivo, ".txt")
  
  # Completar la ruta del archivo
  ruta_completa <- file.path(directorio, nombre_archivo)
  
  # Guardar el resultado en el archivo
  writeLines(paste0("Desviación estándar: ", desviacion_std), con = ruta_completa)
  
  # Devolver el nombre del archivo creado y el valor calculado
  return(list(
    archivo = nombre_archivo,
    desviacion_std = desviacion_std,
    ruta = ruta_completa
  ))
}

# Ejemplo de uso:
# datos <- c(2, 4, 6, 8, 10)
# resultado <- calcular_std_y_guardar(datos)
# print(resultado)
