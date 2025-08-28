import 'dart:io';

/// Ejercicio 3: Calculadora de Batería Móvil
/// Pide al usuario el % actual de batería y la duración total en horas.
/// Estima cuántas horas de uso quedan y muestra modos de ahorro de energía.

void main() {
  print("=== Calculadora de Batería Móvil ===");

  // Leer porcentaje actual de batería
  stdout.write("Ingrese el porcentaje actual de batería (%): ");
  double porcentaje = double.parse(stdin.readLineSync()!);
  // Convierte la entrada en double para poder hacer cálculos

  // Leer la duración total (en horas) que dura la batería al 100%
  stdout.write("¿Cuánto dura aproximadamente la batería de su celular? (en horas) ");
  double horasTotales = double.parse(stdin.readLineSync()!);

  // Cálculo de horas restantes: regla de 3 simple
  double horasRestantes = (porcentaje / 100) * horasTotales;
  print("\n Horas de uso restantes: ${horasRestantes.toStringAsFixed(2)} h");

  // Lista de modos de ahorro predefinidos
  List<String> modosAhorro = [
    "Modo oscuro",
    "Reducir brillo",
    "Desactivar WiFi",
    "Cerrar apps en segundo plano",
  ];

  print("\n Modos de ahorro de energía recomendados:");
  // Recorrer lista e imprimir cada opción
  modosAhorro.forEach((modo) => print("- $modo"));
}
