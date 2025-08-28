import 'dart:io';


class Evento {
  String nombre;
  String fecha;
  String lugar;
  double precio;
  int capacidad;

  Evento(this.nombre, this.fecha, this.lugar, this.precio, this.capacidad);

  // Método para reservar entradas
  bool reservar(int cantidad) {
    // Verifica si hay suficientes entradas disponibles
    if (cantidad <= capacidad) {
      capacidad -= cantidad; // Resta las entradas reservadas
      return true; // Reserva exitosa
    }
    return false; // No se pudo reservar
  }

  // Método para cancelar reservas
  void cancelar(int cantidad) {
    // Suma la cantidad de entradas canceladas
    capacidad += cantidad;
  }

  
  void mostrarInfo() {
    print(
      "$nombre - $fecha - $lugar - Precio: \$${precio.toStringAsFixed(2)} - Disponibles: $capacidad",
    );
  }
}

void main() {
  print("=== Sistema de Reservas de Eventos ===");

  
  List<Evento> eventos = [
    Evento("Concierto Rock", "15/09/2025", "Estadio Central", 100000, 50),
    Evento("Obra de Teatro", "20/09/2025", "Teatro Nacional", 60000, 30),
    Evento("Cine Estreno", "25/09/2025", "Cinema City", 25000, 100),
  ];

  while (true) {
    
    print("\n--- Menú ---");
    print("1. Ver eventos disponibles");
    print("2. Reservar entradas");
    print("3. Cancelar reserva");
    print("4. Salir");

    stdout.write("Opción: ");
    int opcion = int.parse(stdin.readLineSync()!); // Lee la opción del usuario

    if (opcion == 1) {
      // Mostrar todos los eventos disponibles
      for (var e in eventos) {
        e.mostrarInfo();
      }
    } else if (opcion == 2) {
      // Reservar entradas
      stdout.write("Ingrese nombre del evento: ");
      String nombre = stdin.readLineSync()!;
      stdout.write("Ingrese cantidad de entradas: ");
      int cant = int.parse(stdin.readLineSync()!);

      // Busca el evento en la lista
      var evento = eventos.firstWhere(
        (e) => e.nombre == nombre,
        orElse: () => Evento("", "", "", 0, 0),
      );

      // Valida si el evento existe y si la reserva es posible
      if (evento.nombre != "" && evento.reservar(cant)) {
        print("Reserva exitosa.");
      } else {
        print("No hay suficientes lugares o el evento no fue encontrado.");
      }
    } else if (opcion == 3) {
      // Cancelar reserva
      stdout.write("Ingrese nombre del evento: ");
      String nombre = stdin.readLineSync()!;
      stdout.write("Ingrese cantidad de entradas a cancelar: ");
      int cant = int.parse(stdin.readLineSync()!);

      // Busca el evento en la lista
      var evento = eventos.firstWhere(
        (e) => e.nombre == nombre,
        orElse: () => Evento("", "", "", 0, 0),
      );

      // Si existe, se cancelan las entradas
      if (evento.nombre != "") {
        evento.cancelar(cant);
        print("Cancelación exitosa.");
      } else {
        print("Evento no encontrado.");
      }
    } else if (opcion == 4) {
      // Salida del sistema
      print("Saliendo del sistema...");
      break; // Termina el ciclo while
    } else {
      
      print("Opción inválida.");
    }
  }
}
