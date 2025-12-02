class Report {
  // ID del reporte en la base de datos (puede venir nulo cuando aún no se guarda)
  final int? id;

  // ID del usuario que creó el reporte
  final int userId;

  // Nombre de la mascota reportada
  final String petName;

  // Lugar donde se perdió o encontró la mascota
  final String location;

  // Detalles adicionales del reporte (color, collar, comportamiento, etc.)
  final String details;

  // Ruta local de la imagen guardada en el dispositivo
  final String? imagePath;

  // Fecha en la que se creó el reporte
  final DateTime createdAt;

  // Indica si el reporte ya fue resuelto (la mascota fue encontrada o regresada)
  final bool isResolved;

  Report({
    this.id,
    required this.userId,
    required this.petName,
    required this.location,
    required this.details,
    this.imagePath,
    DateTime? createdAt,
    this.isResolved = false,
  }) : createdAt =
           createdAt ?? DateTime.now(); // Si no mandas fecha, se usa la actual

  // Convierte el objeto Report a un mapa para guardarlo en SQLite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'usuario_id': userId,
      'nombre_mascota': petName,
      'ubicacion': location,
      'detalles': details,
      'ruta_imagen': imagePath,
      'creado_en': createdAt
          .toIso8601String(), // Fecha convertida a texto para SQLite
      'resuelto': isResolved
          ? 1
          : 0, // De bool → int porque SQLite no guarda booleanos
    };
  }

  // Crea un Report desde un mapa obtenido de SQLite
  factory Report.fromMap(Map<String, dynamic> map) {
    return Report(
      id: map['id'] as int?, // Puede venir nulo
      userId: map['usuario_id'] as int,
      petName: map['nombre_mascota'] as String,
      location: map['ubicacion'] as String,
      details: map['detalles'] as String,
      imagePath: map['ruta_imagen'] as String?,
      createdAt: DateTime.parse(
        map['creado_en'] as String,
      ), // Convertimos string → DateTime
      isResolved:
          (map['resuelto'] as int) == 1, // Si viene 1 es true, si no es false
    );
  }

  // Permite crear una copia del reporte cambiando solo algunos valores
  // Muy útil cuando quieres actualizar un campo sin tocar los demás
  Report copyWith({
    int? id,
    int? userId,
    String? petName,
    String? location,
    String? details,
    String? imagePath,
    DateTime? createdAt,
    bool? isResolved,
  }) {
    return Report(
      id: id ?? this.id, // Si no mandas uno nuevo, se queda el actual
      userId: userId ?? this.userId,
      petName: petName ?? this.petName,
      location: location ?? this.location,
      details: details ?? this.details,
      imagePath: imagePath ?? this.imagePath,
      createdAt: createdAt ?? this.createdAt,
      isResolved: isResolved ?? this.isResolved,
    );
  }

  @override
  String toString() =>
      'Report(id: $id, userId: $userId, petName: $petName, location: $location)';
}
