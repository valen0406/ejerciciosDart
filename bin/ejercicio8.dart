import 'dart:io';

// Definimos la clase Estudiante
class Estudiante {
  String nombre;
  String id;
  List<double> calificaciones;

  // Constructor de la clase
  Estudiante(this.nombre, this.id, this.calificaciones);

  // Método que calcula el promedio de calificaciones
  double promedio() {
    double suma = 0;
    for (var nota in calificaciones) {
      suma += nota;
    }
    return suma / calificaciones.length;
  }

  // Método que indica si el estudiante aprobó
  bool aprobo() {
    // Si el promedio es mayor o igual a 3.0, aprueba
    return promedio() >= 3.0;
  }

  // Método que genera un reporte del estudiante
  void reporte() {
    print("\nReporte del estudiante: $nombre (ID: $id)");
    print("Calificaciones: $calificaciones");
    print("Promedio: ${promedio().toStringAsFixed(2)}");
    print(aprobo() ? "Aprobó" : "Reprobó");
  }
}

void main() {
  print("=== Sistema de Calificaciones Estudiantil ===");

  List<Estudiante> estudiantes = [];

  stdout.write("¿Cuántos estudiantes desea registrar? ");
  int n = int.parse(stdin.readLineSync()!);

  for (int i = 0; i < n; i++) {
    print("\nRegistro del estudiante ${i + 1}:");

    stdout.write("Nombre: ");
    String nombre = stdin.readLineSync()!;

    stdout.write("ID: ");
    String id = stdin.readLineSync()!;

    stdout.write("Ingrese las calificaciones separadas por comas: ");
    List<String> notasTexto = stdin.readLineSync()!.split(",");

    // Convertimos cada nota en double
    List<double> notas = notasTexto.map((e) {
      // Reemplazamos coma por punto por si el usuario escribe 2,5
      String valor = e.trim().replaceAll(",", ".");
      return double.tryParse(valor) ??
          0.0; // Si no es número válido, lo ponemos en 0
    }).toList();

    estudiantes.add(Estudiante(nombre, id, notas));
  }

  // Generamos reportes individuales
  for (var est in estudiantes) {
    est.reporte();
  }

  // Estadísticas grupales
  double sumaPromedios = 0;
  for (var est in estudiantes) {
    sumaPromedios += est.promedio();
  }

  print("\n--- Estadísticas del Grupo ---");
  print(
    "Promedio general del grupo: ${(sumaPromedios / estudiantes.length).toStringAsFixed(2)}",
  );
}
