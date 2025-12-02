import 'package:sqflite/sqflite.dart'; // Librería para SQLite en Flutter
import 'package:path/path.dart'; // Para manejar rutas de archivos

class DatabaseHelper {
  static const String _databaseName =
      'patitasperdidas.db'; // Nombre del archivo de la base de datos.
  static const int _databaseVersion = 2; // Versión de la BD

  // Nombres de las tablas
  static const String tableUsers = 'usuarios'; // Tabla de usuarios.
  static const String tablePets = 'mascotas'; // Tabla de mascotas.
  static const String tableReports = 'reportes'; // Tabla de reportes.

  // Columnas de tabla usuarios
  static const String columnUserId = 'id'; // ID autoincremental.
  static const String columnUsername = 'nombre_usuario'; // Nombre de usuario.
  static const String columnCurp = 'curp'; // CURP del usuario.
  static const String columnEmail = 'correo'; // Correo.
  static const String columnPassword = 'contrasena'; // Contraseña
  static const String columnCreatedAt = 'creado_en'; // Fecha de creación.

  // Columnas de tabla mascotas
  static const String columnPetId = 'id'; // ID de mascota.
  static const String columnPetUserId =
      'usuario_id'; // Usuario dueño de la mascota.
  static const String columnPetName = 'nombre'; // Nombre de la mascota.
  static const String columnPetBreed = 'raza'; // Raza.
  static const String columnPetColor = 'color'; // Color.
  static const String columnPetImagePath = 'ruta_imagen'; // Ruta de la imagen
  static const String columnPetCreatedAt = 'creado_en'; // Fecha de registro.

  // Columnas de tabla reportes
  static const String columnReportId = 'id'; // ID del reporte.
  static const String columnReportUserId = 'usuario_id'; // Usuario que lo creó.
  static const String columnReportPetName =
      'nombre_mascota'; // Nombre de la mascota reportada.
  static const String columnReportLocation =
      'ubicacion'; // Lugar donde se perdió/vió.
  static const String columnReportDetails = 'detalles'; // Detalles del caso.
  static const String columnReportImagePath =
      'ruta_imagen'; // Ruta de la imagen
  static const String columnReportCreatedAt = 'creado_en'; // Fecha del reporte.
  static const String columnReportIsResolved =
      'resuelto'; // Si ya se resolvió (0/1).

  // Singleton de la base de datos (solo una instancia en toda la app)
  static final DatabaseHelper _instance = DatabaseHelper._internal();

  factory DatabaseHelper() {
    return _instance; // Cada vez que pidas DatabaseHelper, te regresa la misma instancia (patrón singleton).
  }

  DatabaseHelper._internal(); // Constructor privado del singleton para evitar que se creen más instancias.

  static Database?
  _database; // Aquí guardamos la BD en memoria una vez abierta.

  Future<Database> get database async {
    _database ??=
        await _initDatabase(); // Si la BD está cerrada o no existe, la abrimos.
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final databasesPath =
        await getDatabasesPath(); // Ruta donde Android/iOS guardan las bases de datos.
    final path = join(
      databasesPath,
      _databaseName,
    ); // Armamos la ruta completa: carpeta + nombre del archivo.

    return await openDatabase(
      path,
      version: _databaseVersion, // Versión actual (para migraciones).
      onCreate: _onCreate, // Se ejecuta solo la primera vez que se crea la BD.
      onUpgrade:
          _onUpgrade, // Se ejecuta cuando cambias la versión y necesitas migrar datos.
    );
  }

  // Migraciones entre versiones
  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    print('Database upgrade: $oldVersion -> $newVersion');

    if (oldVersion < 2) {
      // Si venimos de una versión antigua, creamos las tablas si no existen
      await _createTablesIfNotExists(db);

      try {
        final usersCount =
            Sqflite.firstIntValue(
              await db.rawQuery(
                "SELECT count(*) FROM sqlite_master WHERE type='table' AND name='users'",
              ),
            ) ??
            0;

        if (usersCount > 0) {
          // Si existía tabla users (en inglés), copiamos datos a la tabla nueva (usuarios)
          try {
            await db.execute(
              '''INSERT OR IGNORE INTO $tableUsers (
                $columnUserId, $columnUsername, $columnCurp, $columnEmail, $columnPassword, $columnCreatedAt
              ) SELECT id, username, ('migrated_' || id) as $columnCurp, email, password, created_at FROM users''',
            );
          } catch (e) {
            print('No fue posible copiar datos de users: $e');
          }

          // Borramos tabla vieja si ya no la necesitamos
          try {
            await db.execute('DROP TABLE IF EXISTS users');
          } catch (_) {}
        }
      } catch (e) {
        print('Error comprobando tabla users: $e');
      }

      // MIGRACIÓN: TABLA pets
      try {
        final petsCount =
            Sqflite.firstIntValue(
              await db.rawQuery(
                "SELECT count(*) FROM sqlite_master WHERE type='table' AND name='pets'",
              ),
            ) ??
            0;

        if (petsCount > 0) {
          try {
            await db.execute(
              '''INSERT OR IGNORE INTO $tablePets (
                $columnPetId, $columnPetUserId, $columnPetName, $columnPetBreed, $columnPetColor, $columnPetImagePath, $columnPetCreatedAt
              ) SELECT id, user_id, name, breed, color, image_path, created_at FROM pets''',
            );
          } catch (e) {
            print('No fue posible copiar datos de pets: $e');
          }

          try {
            await db.execute('DROP TABLE IF EXISTS pets');
          } catch (_) {}
        }
      } catch (e) {
        print('Error comprobando tabla pets: $e');
      }
      // MIGRACIÓN: TABLA reports
      try {
        final reportsCount =
            Sqflite.firstIntValue(
              await db.rawQuery(
                "SELECT count(*) FROM sqlite_master WHERE type='table' AND name='reports'",
              ),
            ) ??
            0;

        if (reportsCount > 0) {
          try {
            await db.execute(
              '''INSERT OR IGNORE INTO $tableReports (
                $columnReportId, $columnReportUserId, $columnReportPetName, $columnReportLocation, $columnReportDetails, $columnReportImagePath, $columnReportCreatedAt, $columnReportIsResolved
              ) SELECT id, user_id, pet_name, location, details, image_path, created_at, resolved FROM reports''',
            );
          } catch (e) {
            print('No fue posible copiar datos de reports: $e');
          }

          try {
            await db.execute('DROP TABLE IF EXISTS reports');
          } catch (_) {}
        }
      } catch (e) {
        print('Error comprobando tabla reports: $e');
      }
    }
  }

  // Crea todas las tablas, pero solo si no existen (útil para migraciones)
  Future<void> _createTablesIfNotExists(Database db) async {
    await db.execute('''CREATE TABLE IF NOT EXISTS $tableUsers (
        $columnUserId INTEGER PRIMARY KEY AUTOINCREMENT,
        $columnUsername TEXT UNIQUE NOT NULL,
        $columnCurp TEXT UNIQUE NOT NULL,
        $columnEmail TEXT UNIQUE NOT NULL,
        $columnPassword TEXT NOT NULL,
        $columnCreatedAt TEXT NOT NULL
      )''');

    await db.execute('''CREATE TABLE IF NOT EXISTS $tablePets (
        $columnPetId INTEGER PRIMARY KEY AUTOINCREMENT,
        $columnPetUserId INTEGER NOT NULL,
        $columnPetName TEXT NOT NULL,
        $columnPetBreed TEXT NOT NULL,
        $columnPetColor TEXT NOT NULL,
        $columnPetImagePath TEXT,
        $columnPetCreatedAt TEXT NOT NULL,
        FOREIGN KEY ($columnPetUserId) REFERENCES $tableUsers ($columnUserId) ON DELETE CASCADE
      )''');

    await db.execute('''CREATE TABLE IF NOT EXISTS $tableReports (
        $columnReportId INTEGER PRIMARY KEY AUTOINCREMENT,
        $columnReportUserId INTEGER NOT NULL,
        $columnReportPetName TEXT NOT NULL,
        $columnReportLocation TEXT NOT NULL,
        $columnReportDetails TEXT NOT NULL,
        $columnReportImagePath TEXT,
        $columnReportCreatedAt TEXT NOT NULL,
        $columnReportIsResolved INTEGER DEFAULT 0,
        FOREIGN KEY ($columnReportUserId) REFERENCES $tableUsers ($columnUserId) ON DELETE CASCADE
      )''');
  }

  Future<void> _onCreate(Database db, int version) async {
    // Crear tabla users
    await db.execute('''CREATE TABLE $tableUsers (
        $columnUserId INTEGER PRIMARY KEY AUTOINCREMENT,   -- ID automático
        $columnUsername TEXT UNIQUE NOT NULL,              -- No se repite
        $columnCurp TEXT UNIQUE NOT NULL,                  -- Tampoco se repite
        $columnEmail TEXT UNIQUE NOT NULL,                 -- Igual
        $columnPassword TEXT NOT NULL,                     -- Contraseña
        $columnCreatedAt TEXT NOT NULL                     -- Fecha guardada
      )''');

    // Crear tabla pets
    await db.execute('''CREATE TABLE $tablePets (
        $columnPetId INTEGER PRIMARY KEY AUTOINCREMENT,
        $columnPetUserId INTEGER NOT NULL,                  -- Dueño
        $columnPetName TEXT NOT NULL,
        $columnPetBreed TEXT NOT NULL,
        $columnPetColor TEXT NOT NULL,
        $columnPetImagePath TEXT,                           -- Imagen opcional
        $columnPetCreatedAt TEXT NOT NULL,
        FOREIGN KEY ($columnPetUserId) REFERENCES $tableUsers ($columnUserId) ON DELETE CASCADE  -- Si borras usuario, se borran sus mascotas
      )''');

    // Crear tabla reports
    await db.execute('''CREATE TABLE $tableReports (
        $columnReportId INTEGER PRIMARY KEY AUTOINCREMENT,
        $columnReportUserId INTEGER NOT NULL,
        $columnReportPetName TEXT NOT NULL,
        $columnReportLocation TEXT NOT NULL,
        $columnReportDetails TEXT NOT NULL,
        $columnReportImagePath TEXT,                        -- Imagen opcional
        $columnReportCreatedAt TEXT NOT NULL,
        $columnReportIsResolved INTEGER DEFAULT 0,          -- 0 = no resuelto
        FOREIGN KEY ($columnReportUserId) REFERENCES $tableUsers ($columnUserId) ON DELETE CASCADE
      )''');
  }

  // Cerrar la base de datos cuando ya no se use
  Future<void> closeDatabase() async {
    if (_database != null) {
      await _database!.close(); // Cerramos la BD para liberar recursos.
      _database = null; // Marcamos que ya no está abierta.
    }
  }
}
