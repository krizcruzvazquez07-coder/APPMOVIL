class User {
  final int? id; // ID del usuario, puede venir vacío si aún no está en la BD.
  final String username; // Nombre de usuario.
  final String curp; // CURP del usuario.
  final String email; // Correo electrónico.
  final String password; // Contraseña.
  final DateTime createdAt; // Fecha en la que se creó el registro.

  User({
    this.id, // ID opcional (cuando aún no existe en SQLite).
    required this.username,
    required this.curp,
    required this.email,
    required this.password,
    DateTime?
    createdAt, // Si no me manda una fecha, se le pone la fecha actual.
  }) : createdAt = createdAt ?? DateTime.now();

  // Convertimos el objeto User a un Mapa (formato que SQLite entiende).
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre_usuario':
          username, // se cambia a 'nombre_usuario' para que coincida con la BD.
      'curp': curp,
      'correo': email,
      'contrasena': password,
      'creado_en': createdAt.toIso8601String(), // Fecha en formato String ISO.
    };
  }

  // Crear un usuario desde un mapa que venga de SQLite.
  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'] as int?, // Convertimos lo que viene del mapa a int.
      username: map['nombre_usuario'] as String,
      curp: map['curp'] as String,
      email: map['correo'] as String,
      password: map['contrasena'] as String,
      createdAt: DateTime.parse(
        map['creado_en'] as String,
      ), // Convertimos el String a DateTime.
    );
  }

  // Permite crear una copia del usuario cambiando solo algunas cosas.
  User copyWith({
    int? id,
    String? username,
    String? curp,
    String? email,
    String? password,
    DateTime? createdAt,
  }) {
    return User(
      id: id ?? this.id, // Si no mandas un nuevo dato, deja el que ya tenía.
      username: username ?? this.username,
      curp: curp ?? this.curp,
      email: email ?? this.email,
      password: password ?? this.password,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  String toString() => 'User(id: $id, username: $username, email: $email)'; // Para imprimir el usuario.
}
