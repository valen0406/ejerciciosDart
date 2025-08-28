import 'dart:io'; // Librería para leer datos desde consola

void main() {
  print("=== Gestor de Gastos Personales ===");

  // Lista para guardar los gastos, cada gasto es un mapa con categoría y monto
  List<Map<String, dynamic>> gastos = [];

  stdout.write("¿Cuántos gastos desea registrar? ");
  int n = int.parse(stdin.readLineSync()!);

  // Bucle para registrar los gastos
  for (int i = 0; i < n; i++) {
    print("\nRegistro del gasto ${i + 1}:");

    stdout.write(
      "Categoría (1: Comida, 2: Transporte, 3: Entretenimiento, 4: Servicios): ",
    );
    String categoria = stdin.readLineSync()!; // Lee lo que escribe el usuario

    stdout.write("Monto en pesos: ");
    double monto = double.parse(stdin.readLineSync()!);

    // Guarda el gasto como un mapa
    gastos.add({"categoria": categoria, "monto": monto});
  }

  // Diccionario para acumular totales por categoría
  Map<String, double> totalesPorCategoria = {};

  double gastoTotal = 0;
  for (var gasto in gastos) {
    String categoria = gasto["categoria"];
    double monto = gasto["monto"];

    // Suma al total de la categoría
    totalesPorCategoria[categoria] =
        (totalesPorCategoria[categoria] ?? 0) + monto;

    //total general
    gastoTotal += monto;
  }

  print("\n--- Resumen de Gastos ---");
  totalesPorCategoria.forEach((cat, total) {
    print("Categoría $cat: \$${total.toStringAsFixed(2)}");
  });
  print("Gasto total del mes: \$${gastoTotal.toStringAsFixed(2)}");
}
