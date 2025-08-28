import 'dart:io'; //'dart:io' para poder usar stdin y stdout (leer/escribir en consola)

void main() {
  print("=== Registro de Usuario ===");


  stdout.write(
    "Ingrese nombre de usuario: ",
  ); // Muestra mensaje sin salto de línea
  String usuario = stdin
      .readLineSync()!; // Lee lo que escribe el usuario en consola y lo guarda en 'usuario'

  String contrasena = "";
  do {
    stdout.write("Ingrese contraseña (mínimo 8 caracteres): ");
    contrasena = stdin.readLineSync()!; // Lee la contraseña
    if (contrasena.length < 8) {
      print("Error: La contraseña debe tener al menos 8 caracteres.");
    }
  } while (contrasena.length < 8); // Si no cumple, vuelve a preguntar

  String email = "";
  do {
    stdout.write("Ingrese email: ");
    email = stdin.readLineSync()!;
    if (!email.contains("@")) {
      print(" Error: El email debe contener '@'.");
    }
  } while (!email.contains("@")); // Si no lo tiene, repete la pregunta

  int edad = 0;
  do {
    stdout.write("Ingrese edad: ");
    // int.tryParse intenta convertir el texto a número entero
    // Si el usuario escribe letras u otra cosa, devuelve null
    // Con "?? 0" dice que, si es null, se guarde como 0
    edad = int.tryParse(stdin.readLineSync()!) ?? 0;

    if (edad <= 13) {
      print("Error: Debe ser mayor de 13 años.");
    }
  } while (edad <= 13); 

  String telefono = "";
  do {
    stdout.write("Ingrese número de teléfono (10 dígitos): ");
    telefono = stdin.readLineSync()!; // lee lo que escribe el usuario
    if (telefono.length != 10 || int.tryParse(telefono) == null) {
      // int.tryParse intenta convertir el teléfono a número
      // Si no puede (porque tiene letras u otros símbolos), devuelve null
      print("Error: El teléfono debe tener 10 dígitos numéricos.");
    }
  } while (telefono.length != 10 ||
      int.tryParse(telefono) == null); // Repite hasta que cumpla

  print("\nRegistro exitoso!");
  print("Usuario: $usuario, Email: $email, Edad: $edad, Teléfono: $telefono");
}
