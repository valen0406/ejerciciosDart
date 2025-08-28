import 'dart:io';

void main() {
  print("=== Localizador de Servicios Cercanos en Popayán ===");

  // Lista de servicios 
  final List<Map<String, dynamic>> servicios = [

    {
      "tipo": "restaurante",
      "nombre": "La Arepita",
      "direccion": "Calle 10 #5-20, Centro",
      "calificacion": 4.5,
    },
    {
      "tipo": "restaurante",
      "nombre": "Pizza Max",
      "direccion": "Carrera 15 #23-11, Centro",
      "calificacion": 4.8,
    },
    {
      "tipo": "restaurante",
      "nombre": "Tienda Vieja",
      "direccion": "Calle 5 #7-24, Centro",
      "calificacion": 4.6,
    },
    {
      "tipo": "restaurante",
      "nombre": "La Fonda de Juancho",
      "direccion": "Cra. 9 # 25N-50, Sector Norte",
      "calificacion": 4.4,
    },

    {
      "tipo": "farmacia",
      "nombre": "Farmatodo",
      "direccion": "Av. 7 #45-60",
      "calificacion": 4.2,
    },
    {
      "tipo": "farmacia",
      "nombre": "Drogas La Rebaja",
      "direccion": "Calle 4 #7-40, Centro",
      "calificacion": 4.3,
    },

    {
      "tipo": "cajero",
      "nombre": "Cajero Bancolombia Centro",
      "direccion": "Calle 5 #6-20, Parque Caldas",
      "calificacion": 4.1,
    },
    {
      "tipo": "cajero",
      "nombre": "Cajero Davivienda Parque Caldas",
      "direccion": "Cra. 7 #4-50, Centro",
      "calificacion": 4.3,
    },
    {
      "tipo": "cajero",
      "nombre": "Cajero BBVA Campanario",
      "direccion": "C.C. Campanario, Cra. 9 #25N-50",
      "calificacion": 4.0,
    },
    {
      "tipo": "cajero",
      "nombre": "Cajero Banco de Bogotá Centro",
      "direccion": "Calle 5 #7-10",
      "calificacion": 4.2,
    },

    {
      "tipo": "banco",
      "nombre": "Bancolombia - Sucursal Centro",
      "direccion": "Calle 4 #6-30, Centro",
      "calificacion": 4.4,
    },
    {
      "tipo": "banco",
      "nombre": "Banco de Bogotá - Popayán",
      "direccion": "Calle 5 #7-10, Centro",
      "calificacion": 4.2,
    },
    {
      "tipo": "banco",
      "nombre": "Davivienda - Popayán Centro",
      "direccion": "Cra. 7 #4-60, Centro",
      "calificacion": 4.3,
    },
    {
      "tipo": "banco",
      "nombre": "BBVA - Popayán",
      "direccion": "Av. Panamericana, Sector Norte",
      "calificacion": 4.1,
    },
    {
      "tipo": "banco",
      "nombre": "Banco Agrario - Popayán",
      "direccion": "Calle 6 #8-12, Centro",
      "calificacion": 4.0,
    },
    {
      "tipo": "banco",
      "nombre": "Banco de Occidente - Popayán",
      "direccion": "Calle 5 #8-30, Centro",
      "calificacion": 4.1,
    },

    {
      "tipo": "hospital",
      "nombre": "Hospital Universitario San José",
      "direccion": "Carrera 6 #10-36",
      "calificacion": 4.1,
    },
    {
      "tipo": "hospital",
      "nombre": "Clínica La Estancia",
      "direccion": "Carrera 9 #24N-06",
      "calificacion": 4.2,
    },
    {
      "tipo": "hospital",
      "nombre": "Hospital Susana López de Valencia",
      "direccion": "Vía al Bosque, Popayán",
      "calificacion": 4.0,
    },

    {
      "tipo": "veterinaria",
      "nombre": "Clínica Veterinaria Sanimascotas",
      "direccion": "Cra. 6 #26-28",
      "calificacion": 4.7,
    },
    {
      "tipo": "veterinaria",
      "nombre": "Animal Vets",
      "direccion": "Calle 8 Nte. #10-08",
      "calificacion": 4.5,
    },
    {
      "tipo": "veterinaria",
      "nombre": "Veterinaria Dachi",
      "direccion": "Calle 8 #14-39, Las Américas",
      "calificacion": 4.6,
    },
    {
      "tipo": "veterinaria",
      "nombre": "Mascotas Veterinaria",
      "direccion": "Cra. 9 #6N-35, Av. Champagnat",
      "calificacion": 4.4,
    },
  ];

  final List<String> tipos = [
    "restaurante",
    "farmacia",
    "cajero",
    "banco",
    "hospital",
    "veterinaria",
  ];


  print("\nSeleccione el tipo de servicio:");
  for (int i = 0; i < tipos.length; i++) {
    print("${i + 1}. ${tipos[i]}");
  }

  stdout.write("Ingrese el número de opción: ");
  int opcion = int.tryParse(stdin.readLineSync() ?? "") ?? 0;

  if (opcion < 1 || opcion > tipos.length) {
    print("Opción inválida. Debe elegir entre 1 y ${tipos.length}.");
    return;
  }

  String tipoBuscar = tipos[opcion - 1];

  // Filtra la lista por el tipo de servicio
  final filtrados = servicios
      .where((s) => (s["tipo"] as String) == tipoBuscar)
      .toList();

  
  filtrados.sort(
    (a, b) =>
        (b["calificacion"] as double).compareTo(a["calificacion"] as double),
  );


  print("\n--- Servicios encontrados ($tipoBuscar) ---");
  for (final s in filtrados) {
    print("${s["nombre"]} - ${s["direccion"]} ( ${s["calificacion"]})");
  }
}
