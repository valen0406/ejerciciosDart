import 'dart:io';

/// Ejercicio 1: Calculadora de Datos Móviles
/// Este programa pide al usuario cuántos MB consumió en la semana,
/// calcula el promedio diario, revisa si sobrepasa un plan de 2GB
/// y estima cuántos días durará el plan con ese consumo.

void main() {
  const double planGB = 2.0; // Plan fijo de 2GB
  const int diasMes = 30; // Un mes de 30 días

  print("=== Calculadora de Datos Móviles ===");

  // Leer el consumo semanal ingresado por el usuario
  stdout.write("Ingrese el consumo de datos en MB durante la semana: ");
  double consumoSemana = double.parse(stdin.readLineSync()!);
  // stdin.readLineSync()! -> lee un texto desde teclado
  // double.parse(...) -> convierte ese texto en número decimal (double)

  // Calcular promedio diario (MB por día)
  double promedioDiario = consumoSemana / 7;

  // Convertir MB a GB para estimar el consumo en un mes
  // (promedio diario * cantidad de días) / 1024 porque 1GB = 1024MB
  double consumoMensualGB = (promedioDiario * diasMes) / 1024;

  print("\nPromedio diario: ${promedioDiario.toStringAsFixed(2)} MB");

  if (consumoMensualGB > planGB) {
    
    print(
      "Ya superó su plan de 2GB. Su consumo estimado es de "
      "${consumoMensualGB.toStringAsFixed(2)} GB.",
    );
  } else if (consumoMensualGB == planGB) {
    // Si el cálculo es exactamente igual al plan
    print("Va a consumir exactamente los 2GB del plan.");
  } else {
    // Caso en el que todavía no se supera el plan
    // Calcular cuántos días duraría el plan con este consumo
    double diasRestantes = (planGB * 1024) / promedioDiario;
    print(
      "Con este consumo, le quedan ${diasRestantes.toStringAsFixed(0)} días "
      "antes de agotar los 2GB.", //.toStringAsFixed(n) se usa para redondear un número decimal
    );
  }
}
