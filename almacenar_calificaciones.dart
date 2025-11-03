import 'dart:io';
import 'dart:math';

void main() {
  // Crear un Map para almacenar calificaciones
  Map<String, double> calificaciones = {
    'Matemáticas': 85.5,
    'Ciencias': 92.0,
    'Historia': 78.5,
    'Literatura': 88.0,
    'Arte': 95.5,
  };

  // Generar un nombre de archivo aleatorio
  String nombreArchivo = generarNombreAleatorio();

  // Guardar el Map en un archivo
  guardarCalificacionesEnArchivo(calificaciones, nombreArchivo);

  print('Calificaciones guardadas en: $nombreArchivo');
}

String generarNombreAleatorio() {
  const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
  final random = Random();
  String nombre = 'calificaciones_';
  
  for (int i = 0; i < 8; i++) {
    nombre += chars[random.nextInt(chars.length)];
  }
  
  nombre += '.txt';
  return nombre;
}

void guardarCalificacionesEnArchivo(Map<String, double> calificaciones, String nombreArchivo) {
  File archivo = File(nombreArchivo);
  
  try {
    // Convertir el Map a una representación de texto
    String contenido = '';
    calificaciones.forEach((materia, calificacion) {
      contenido += '$materia: $calificacion\n';
    });
    
    // Escribir en el archivo
    archivo.writeAsStringSync(contenido);
  } catch (e) {
    print('Error al escribir en el archivo: $e');
  }
}