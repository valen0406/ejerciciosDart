import 'dart:io';

// Clase Cliente
class Cliente {
  String nombre;
  String direccion;
  String telefono;

  Cliente(this.nombre, this.direccion, this.telefono);
}

// Clase Producto
class Producto {
  String nombre;
  double precio;

  Producto(this.nombre, this.precio);
}

// Clase Pedido
class Pedido {
  Cliente cliente;
  List<Producto> productos;
  double costoDomicilio;
  int tiempoEntrega;

  Pedido(this.cliente, this.productos, this.costoDomicilio, this.tiempoEntrega);

  // Método para calcular total
  double calcularTotal() {
    double total = costoDomicilio;
    for (var p in productos) {
      total += p.precio;
    }
    return total;
  }
}

void main() {
  print("=== Sistema de Entregas a Domicilio ===");

  
  List<Cliente> clientes = [
    Cliente("Salome", "Calle 123", "3101234567"),
    Cliente("Alexander", "Calle 456", "3107654321"),
    Cliente("Maria", "Calle 789", "3101112222"),
  ];

  
  List<Producto> productosDisponibles = [
    Producto("Pizza", 35_000),
    Producto("Gaseosa", 8_000),
    Producto("Helado", 12_000),
    Producto("Ensalada", 15_000),
    Producto("Agua", 5_000),
  ];

  
  print("\n--- Seleccione un cliente ---");
  for (int i = 0; i < clientes.length; i++) {
    print(
      "${i + 1}. ${clientes[i].nombre} - ${clientes[i].direccion} - ${clientes[i].telefono}",
    );
  }
  stdout.write("Opción: ");
  int opcionCliente = int.parse(stdin.readLineSync()!);
  Cliente clienteSeleccionado = clientes[opcionCliente - 1];

  // Seleccionar productos
  List<Producto> carrito = [];
  while (true) {
    print("\n--- Menú de productos ---");
    for (int i = 0; i < productosDisponibles.length; i++) {
      print(
        "${i + 1}. ${productosDisponibles[i].nombre} - \$${productosDisponibles[i].precio}",
      );
    }
    print("0. Finalizar selección");

    stdout.write("Seleccione un producto (número): ");
    int opcionProducto = int.parse(stdin.readLineSync()!);

    if (opcionProducto == 0) {
      break;
    } else if (opcionProducto > 0 &&
        opcionProducto <= productosDisponibles.length) {
      carrito.add(productosDisponibles[opcionProducto - 1]);
      print(
        "${productosDisponibles[opcionProducto - 1].nombre} agregado al pedido.",
      );
    } else {
      print("Opción inválida.");
    }
  }

  // Crear pedido
  Pedido pedido = Pedido(clienteSeleccionado, carrito, 5_000, 30);

  
  print("\n=== Resumen del Pedido ===");
  print("Cliente: ${clienteSeleccionado.nombre}");
  print("Dirección: ${clienteSeleccionado.direccion}");
  print("Teléfono: ${clienteSeleccionado.telefono}");
  print("\nProductos:");
  for (var p in carrito) {
    print("- ${p.nombre}: \$${p.precio}");
  }
  print("Costo domicilio: \$${pedido.costoDomicilio}");
  print("Total del pedido: \$${pedido.calcularTotal()}");
  print("Tiempo estimado de entrega: ${pedido.tiempoEntrega} minutos");
}
