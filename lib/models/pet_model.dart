class Pet {
  final int? id; // ID de la mascota (puede venir nulo porque SQLite lo genera)
  final int userId; // El usuario al que pertenece la mascota
  final String name; // Nombre de la mascota
  final String breed; // Raza
  final String color; // Color
  final String? imagePath; // Ruta de la imagen guardada en el dispositivo
  final DateTime createdAt; // Fecha de creación del registro

  Pet({
    this.id,
    required this.userId,
    required this.name,
    required this.breed,
    required this.color,
    this.imagePath,
    DateTime? createdAt,
  }) : createdAt =
           createdAt ??
           DateTime.now(); // Si no viene fecha, le ponemos la fecha actual

  // Convertir la mascota a un mapa para guardarla en SQLite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'usuario_id': userId,
      'nombre': name,
      'raza': breed,
      'color': color,
      'ruta_imagen': imagePath,
      'creado_en': createdAt.toIso8601String(), // Lo guardamos como texto ISO
    };
  }

  // Crear una mascota desde un mapa de SQLite
  factory Pet.fromMap(Map<String, dynamic> map) {
    return Pet(
      id: map['id'] as int?,
      userId: map['usuario_id'] as int,
      name: map['nombre'] as String,
      breed: map['raza'] as String,
      color: map['color'] as String,
      imagePath: map['ruta_imagen'] as String?,
      createdAt: DateTime.parse(
        map['creado_en'] as String,
      ), // Convertimos la fecha de texto a DateTime
    );
  }
  // Permite crear una copia de la mascota cambiando solo algunos campos
  Pet copyWith({
    int? id,
    int? userId,
    String? name,
    String? breed,
    String? color,
    String? imagePath,
    DateTime? createdAt,
  }) {
    return Pet(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      breed: breed ?? this.breed,
      color: color ?? this.color,
      imagePath: imagePath ?? this.imagePath,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  String toString() =>
      'Pet(id: $id, userId: $userId, name: $name, breed: $breed, color: $color, imagePath: $imagePath)';
}
