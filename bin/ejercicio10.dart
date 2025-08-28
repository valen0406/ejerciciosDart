import 'dart:io';

// Clase para representar un plan de datos
class PlanDatos {
  String nombre;
  double gbIncluidos;
  double costoMensual;
  double costoExtraPorGB;

  PlanDatos(
    this.nombre,
    this.gbIncluidos,
    this.costoMensual,
    this.costoExtraPorGB,
  );

  // Método que calcula el costo total según consumo del usuario
  double calcularCosto(double consumoGB) {
    if (consumoGB <= gbIncluidos) {
      return costoMensual;
    } else {
      double extra = consumoGB - gbIncluidos;
      return costoMensual + (extra * costoExtraPorGB);
    }
  }

  // Método que genera el detalle del costo
  String detalleCosto(double consumoGB) {
    if (consumoGB <= gbIncluidos) {
      return "\$$costoMensual (dentro de los ${gbIncluidos.toInt()} GB incluidos)";
    } else {
      double extra = consumoGB - gbIncluidos;
      double costoExtra = extra * costoExtraPorGB;
      double total = costoMensual + costoExtra;
      return "\$$total (incluye \$$costoMensual + ${extra.toStringAsFixed(1)} GB extra a \$$costoExtraPorGB c/u)";
    }
  }
}

void main() {
  print("=== Calculadora de Plan de Datos ===");

  var plan1 = PlanDatos("Plan Básico", 5, 30000, 5000);
  var plan2 = PlanDatos("Plan Medio", 10, 50000, 4500);
  var plan3 = PlanDatos("Plan Premium", 20, 80000, 4000);

  List<PlanDatos> planes = [plan1, plan2, plan3];

  stdout.write("Ingrese su consumo mensual en GB: ");
  double consumo = double.parse(stdin.readLineSync()!);

  // Calcular el costo de cada plan
  PlanDatos mejorPlan = planes.first;
  double menorCosto = mejorPlan.calcularCosto(consumo);

  print("\n--- Costos según su consumo ---");
  for (var plan in planes) {
    double costo = plan.calcularCosto(consumo);
    print("${plan.nombre}: ${plan.detalleCosto(consumo)}");

    if (costo < menorCosto) {
      menorCosto = costo;
      mejorPlan = plan;
    }
  }

  print(
    "\nEl plan más económico para usted es: ${mejorPlan.nombre} con un costo de \$$menorCosto",
  );
}
