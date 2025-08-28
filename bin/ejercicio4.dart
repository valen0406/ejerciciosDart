import 'dart:io'; // Librería necesaria para leer y escribir en consola

void main() {
  print("=== Conversor de Unidades para Móviles ===");

  print("Seleccione una opción:");
  print("1. Temperatura (Celsius ↔ Fahrenheit)");
  print("2. Distancia (m, km, millas)");
  print("3. Peso (g, kg, lb)");
  print("4. Almacenamiento (KB, MB, GB)");

  stdout.write("Opción: ");
  int opcion = int.parse(stdin.readLineSync()!);
  // stdin.readLineSync() lee un texto de la consola
  // int.parse() convierte ese texto en un número entero

  switch (opcion) {
    case 1:
      stdout.write("Ingrese la temperatura en Celsius: ");
      double celsius = double.parse(stdin.readLineSync()!);
      // Convierte lo que ingresa el usuario a número decimal (double)
      double fahrenheit = (celsius * 9 / 5) + 32;
      // Fórmula de conversión a Fahrenheit
      print("$celsius °C = $fahrenheit °F");
      break;

    case 2:
      stdout.write("Ingrese distancia en metros: ");
      double metros = double.parse(stdin.readLineSync()!);
      double km = metros / 1000; // Conversión de metros a kilómetros
      double millas = metros / 1609; // Conversión aproximada de metros a millas
      print(
        "$metros m = ${km.toStringAsFixed(2)} km = ${millas.toStringAsFixed(2)} mi",
      );
      break;

    case 3:
      stdout.write("Ingrese peso en gramos: ");
      double gramos = double.parse(stdin.readLineSync()!);
      double kg = gramos / 1000; // Conversión de gramos a kilogramos
      double libras = gramos / 453.6; // Conversión de gramos a libras
      print(
        "$gramos g = ${kg.toStringAsFixed(2)} kg = ${libras.toStringAsFixed(2)} lb",
      );
      break;

    case 4:
      stdout.write("Ingrese tamaño en KB: ");
      double kb = double.parse(stdin.readLineSync()!);
      double mb = kb / 1024; // Conversión de KB a MB
      double gb = mb / 1024; // Conversión de MB a GB
      print(
        "$kb KB = ${mb.toStringAsFixed(2)} MB = ${gb.toStringAsFixed(4)} GB",
      );
      break;

    default:
      print("Opción inválida.");
  }
}
