import 'dart:io';

/// Ejercicio 2: Gestor de Contactos Básico
/// Permite registrar hasta 5 contactos (nombre, teléfono, email).
/// Los guarda en una lista de mapas, los muestra y permite buscarlos.

void main() {
  // Lista de contactos, cada contacto es un Map con claves y valores
  List<Map<String, String>> contactos = [];

  print("=== Gestor de Contactos ===");

  // Ciclo for para registrar 5 contactos
  for (int i = 0; i < 5; i++) {
    print("\nRegistro contacto ${i + 1}:");

    stdout.write("Nombre: "); //stdout.write imprime en pantalla pero no agrega un salto de línea al final.
    String nombre = stdin.readLineSync()!; // lee el nombre desde teclado

    stdout.write("Teléfono: ");
    String telefono = stdin.readLineSync()!; // lee el teléfono

    stdout.write("Email: ");
    String email = stdin.readLineSync()!; // lee el email

    // Se agrega el contacto a la lista como un Map
    contactos.add({"nombre": nombre, "telefono": telefono, "email": email});
  }
  
  print("\n📋 Contactos registrados:");
  for (var c in contactos) {
    print(c); // imprime el Map completo
  }

  stdout.write("\nBuscar contacto por nombre: ");
  String nombreBusqueda = stdin.readLineSync()!;

  // .where() filtra contactos cuyo nombre sea igual al buscado (ignorando mayúsculas)
  var resultado = contactos.where(
    (c) => c["nombre"]!.toLowerCase() == nombreBusqueda.toLowerCase(),
  );

  // Validación: si se encontró el contacto o no
  if (resultado.isNotEmpty) { //(resultado.isNotEmpty) Verifica que la variable 'resultado' no esté vacía
    print("Contacto encontrado: ${resultado.first}");
  } else {
    print("No se encontró el contacto.");
  }

  // Mostrar cuántos contactos hay en total
  print("\nTotal de contactos: ${contactos.length}");
}
