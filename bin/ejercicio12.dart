import 'dart:io';

// Clase que representa una Actividad física
class Actividad {
  String tipo; 
  int minutos; 
  double caloriasPorMinuto; 
  double distanciaKm; 

  // Constructor
  Actividad(this.tipo, this.minutos, this.caloriasPorMinuto, this.distanciaKm);

  
  double caloriasTotales() {
    return minutos * caloriasPorMinuto;
  }
}

void main() {
  print("=== Monitor de Actividad Física ===");

  List<Actividad> actividades = []; // Lista donde guarda las actividades

  
  stdout.write("¿Cuántas actividades desea registrar esta semana? ");
  int n = int.parse(stdin.readLineSync()!);


  stdout.write("Ingrese su objetivo semanal de actividad en minutos: ");
  int objetivoSemanal = int.parse(stdin.readLineSync()!);
  // Bucle para registrar cada actividad
  for (int i = 0; i < n; i++) {
    print("\nRegistro de actividad ${i + 1}:");

    stdout.write("Tipo de actividad (1. Caminar, 2. Correr, 3. Bicicleta): ");
    String tipo = stdin.readLineSync()!;

    stdout.write("Duración en minutos: ");
    int minutos = int.parse(stdin.readLineSync()!);

    stdout.write("Calorías quemadas por minuto: ");
    double caloriasPorMinuto = double.parse(stdin.readLineSync()!);

    stdout.write("Distancia recorrida (km): ");
    double distancia = double.parse(stdin.readLineSync()!);

    // Guarda la actividad en la lista
    actividades.add(Actividad(tipo, minutos, caloriasPorMinuto, distancia));
  }

  // Variables acumuladoras para estadísticas semanales
  double totalCalorias = 0;
  double totalDistancia = 0;
  int totalMinutos = 0;

  // sumar sus valores
  for (var act in actividades) {
    totalCalorias += act.caloriasTotales();
    totalDistancia += act.distanciaKm;
    totalMinutos += act.minutos;
  }

  // el resumen semanal
  print("\n--- Estadísticas Semanales ---");
  print("Calorías quemadas: ${totalCalorias.toStringAsFixed(2)}");
  print("Distancia recorrida: ${totalDistancia.toStringAsFixed(2)} km");
  print("Tiempo total de actividad: $totalMinutos min");

  //  Comprueba si alcanzó su objetivo semanal
  if (totalMinutos >= objetivoSemanal) {
    print(
      "¡Felicidades! Cumplió su objetivo semanal de $objetivoSemanal min.",
    );
  } else {
    print("No cumplió su objetivo semanal de $objetivoSemanal min.");
  }
}
