import 'dart:io';

// Clase base Transporte
class Transporte {
  String nombre;
  double tarifaPorKm;

  Transporte(this.nombre, this.tarifaPorKm);

  // Método que calcula el costo según distancia
  double calcularCosto(double distancia) {
    return distancia * tarifaPorKm;
  }
}

void main() {
  print("=== Calculadora de Tarifas de Transporte ===");

  // Creamos los objetos de transporte
  var bus = Transporte("Bus", 500);
  var metro = Transporte("Metro", 700);
  var taxi = Transporte("Taxi", 1500);
  var app = Transporte("App Móvil", 2000);

  stdout.write("Ingrese la distancia recorrida en km: ");
  double distancia = double.parse(stdin.readLineSync()!);

  print("\nSeleccione el medio de transporte:");
  print("1. Bus");
  print("2. Metro");
  print("3. Taxi");
  print("4. App Móvil");

  stdout.write("Opción: ");
  int opcion = int.parse(stdin.readLineSync()!);

  Transporte? transporteSeleccionado;

  switch (opcion) {
    case 1:
      transporteSeleccionado = bus;
      break;
    case 2:
      transporteSeleccionado = metro;
      break;
    case 3:
      transporteSeleccionado = taxi;
      break;
    case 4:
      transporteSeleccionado = app;
      break;
    default:
      print("Opción inválida.");
      return;
  }
  double costo = transporteSeleccionado.calcularCosto(distancia);
  print(
    "\nEl costo del viaje en ${transporteSeleccionado.nombre} es: \$${costo.toStringAsFixed(2)}",
  );
}
