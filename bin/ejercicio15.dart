import 'dart:io';

// Clase UsuarioMovil
class UsuarioMovil {
  String nombre;
  String biografia;
  int seguidores;
  int publicaciones;
  DateTime fechaRegistro;

  UsuarioMovil(
    this.nombre,
    this.biografia,
    this.seguidores,
    this.publicaciones,
    this.fechaRegistro,
  );

  void actualizarBiografia(String nuevaBio) {
    biografia = nuevaBio;
  }

  void incrementarSeguidores(int cantidad) {
    seguidores += cantidad;
  }

  void nuevaPublicacion() {
    publicaciones++;
  }

  void mostrarEstadisticas() {
    print("\n--- Perfil del Usuario ---");
    print("Usuario: $nombre");
    print("Biografía: $biografia");
    print("Seguidores: $seguidores");
    print("Publicaciones: $publicaciones");
    print("Fecha de registro: ${fechaRegistro.toLocal()}");
  }
}

void main() {
  print("=== Red Social Básica - Registro e Inicio de Sesión ===");

  List<UsuarioMovil> usuarios = []; // Lista de usuarios registrados
  UsuarioMovil? usuarioActual; // Usuario logueado

  while (true) {
    if (usuarioActual == null) {
      // Menú principal: sin sesión
      print("\n--- Menú Principal ---");
      print("1. Registrarse");
      print("2. Iniciar sesión");
      print("3. Salir");

      stdout.write("Seleccione una opción: ");
      int opcion = int.parse(stdin.readLineSync()!);

      if (opcion == 1) {
        // Registrar nuevo usuario
        stdout.write("Ingrese nombre de usuario: ");
        String nombre = stdin.readLineSync()!;
        stdout.write("Ingrese una biografía: ");
        String bio = stdin.readLineSync()!;
        usuarios.add(UsuarioMovil(nombre, bio, 0, 0, DateTime.now()));
        print("Usuario registrado con éxito.");
      } else if (opcion == 2) {
        // Iniciar sesión
        stdout.write("Ingrese nombre de usuario: ");
        String nombre = stdin.readLineSync()!;
        var usuario = usuarios.firstWhere(
          (u) => u.nombre == nombre,
          orElse: () => UsuarioMovil("", "", 0, 0, DateTime.now()),
        );

        if (usuario.nombre != "") {
          usuarioActual = usuario;
          print("Sesión iniciada como ${usuarioActual.nombre}");
        } else {
          print("Usuario no encontrado. Regístrese primero.");
        }
      } else if (opcion == 3) {
        print("Saliendo del sistema...");
        break;
      } else {
        print("Opción inválida.");
      }
    } else {
      
      print("\n--- Menú de Usuario (${usuarioActual.nombre}) ---");
      print("1. Ver estadísticas del perfil");
      print("2. Actualizar biografía");
      print("3. Incrementar seguidores");
      print("4. Nueva publicación");
      print("5. Cerrar sesión");

      stdout.write("Seleccione una opción: ");
      int opcion = int.parse(stdin.readLineSync()!);

      if (opcion == 1) {
        usuarioActual.mostrarEstadisticas();
      } else if (opcion == 2) {
        stdout.write("Ingrese la nueva biografía: ");
        String nuevaBio = stdin.readLineSync()!;
        usuarioActual.actualizarBiografia(nuevaBio);
        print("Biografía actualizada.");
      } else if (opcion == 3) {
        stdout.write("¿Cuántos seguidores ganó? ");
        int cantidad = int.parse(stdin.readLineSync()!);
        usuarioActual.incrementarSeguidores(cantidad);
        print("Seguidores actualizados.");
      } else if (opcion == 4) {
        usuarioActual.nuevaPublicacion();
        print("Nueva publicación registrada.");
      } else if (opcion == 5) {
        print("Sesión cerrada.");
        usuarioActual = null;
      } else {
        print("Opción inválida.");
      }
    }
  }
}
