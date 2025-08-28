import 'dart:io';

// Clase que representa un producto
class Producto {
  String nombre;
  double precio;
  String categoria;
  bool disponible;

  Producto(this.nombre, this.precio, this.categoria, this.disponible);
}


double calcularSubtotal(List<Producto> carrito) {
  double subtotal = 0;
  for (var p in carrito) {
    if (p.disponible) {
      subtotal += p.precio;
    }
  }
  return subtotal;
}

double calcularDescuento(double subtotal) {
  return subtotal * 0.10; // 10% descuento
}

double calcularImpuestos(double subtotal, double descuento) {
  return (subtotal - descuento) * 0.19; // 19% IVA
}

double calcularTotal(double subtotal, double descuento, double impuestos) {
  return subtotal - descuento + impuestos;
}

void main() {
  print("=== Carrito de Compras Online ===");

  
  List<Producto> catalogo = [
    Producto("Camiseta", 50_000, "Ropa", true),
    Producto("Zapatos", 120_000, "Ropa", true),
    Producto("Celular", 800_000, "Tecnología", true),
    Producto("Audífonos", 150_000, "Tecnología", false), // No disponible
    Producto("Libro", 35_000, "Educación", true),
    Producto("Cafetera", 200_000, "Hogar", true),
  ];

  List<Producto> carrito = [];

  
  while (true) {
    print("\n--- Menú ---");
    print("1. Ver catálogo de productos");
    print("2. Agregar producto al carrito");
    print("3. Ver carrito y calcular total");
    print("4. Salir");

    stdout.write("Seleccione una opción: ");
    int opcion = int.parse(stdin.readLineSync()!);

    if (opcion == 1) {
      
      print("\n--- Catálogo ---");
      for (int i = 0; i < catalogo.length; i++) {
        var p = catalogo[i];
        print(
          "${i + 1}. ${p.nombre} - \$${p.precio} (${p.categoria}) ${p.disponible ? '' : '(No disponible)'}",
        );
      }
    } else if (opcion == 2) {
      // Agregar producto
      stdout.write("Ingrese el número del producto: ");
      int num = int.parse(stdin.readLineSync()!);

      if (num > 0 && num <= catalogo.length) {
        var prod = catalogo[num - 1];
        if (prod.disponible) {
          carrito.add(prod);
          print("${prod.nombre} agregado al carrito.");
        } else {
          print("Este producto no está disponible.");
        }
      } else {
        print("Número inválido.");
      }
    } else if (opcion == 3) {
      if (carrito.isEmpty) {
        print("El carrito está vacío.");
      } else {
        double subtotal = calcularSubtotal(carrito);
        double descuento = calcularDescuento(subtotal);
        double impuestos = calcularImpuestos(subtotal, descuento);
        double total = calcularTotal(subtotal, descuento, impuestos);

        print("\n--- Carrito ---");
        for (var p in carrito) {
          print("- ${p.nombre}: \$${p.precio}");
        }
        print("\nSubtotal: \$${subtotal.toStringAsFixed(2)}");
        print("Descuento: -\$${descuento.toStringAsFixed(2)}");
        print("Impuestos: +\$${impuestos.toStringAsFixed(2)}");
        print("Total final: \$${total.toStringAsFixed(2)}");
      }
    } else if (opcion == 4) {
      print("Saliendo del sistema...");
      break;
    } else {
      print("Opción inválida.");
    }
  }
}
