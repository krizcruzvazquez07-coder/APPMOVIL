import 'package:sqflite/sqflite.dart';
import '../models/user_model.dart';
import '/database/database_helper.dart';

class UserRepository {
  final DatabaseHelper _databaseHelper = DatabaseHelper();
  // Este helper es el que maneja la conexión a la base de datos.

  // Crear un nuevo usuario
  Future<int> createUser(User user) async {
    final db = await _databaseHelper.database; // Abrimos la BD
    return await db.insert(
      DatabaseHelper.tableUsers, // Insertamos en la tabla users
      user.toMap(), // Convertimos el user a mapa
      conflictAlgorithm: ConflictAlgorithm.replace,
      // Si ya existe con el mismo ID, lo reemplaza.
    );
  }

  // Obtener usuario por ID
  Future<User?> getUserById(int id) async {
    final db = await _databaseHelper.database;
    final maps = await db.query(
      DatabaseHelper.tableUsers, // Consultamos la tabla users
      where: '${DatabaseHelper.columnUserId} = ?', // Filtro por ID
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      return User.fromMap(maps.first); // Si trae algo, lo convertimos a User
    }
    return null; // Si no existe, regreso null
  }

  // Obtener usuario por email
  Future<User?> getUserByEmail(String email) async {
    final db = await _databaseHelper.database;
    final maps = await db.query(
      DatabaseHelper.tableUsers,
      where: '${DatabaseHelper.columnEmail} = ?', // Filtro por correo
      whereArgs: [email],
    );

    if (maps.isNotEmpty) return User.fromMap(maps.first);
    return null;
  }

  // Obtener usuario por username
  Future<User?> getUserByUsername(String username) async {
    final db = await _databaseHelper.database;
    final maps = await db.query(
      DatabaseHelper.tableUsers,
      where: '${DatabaseHelper.columnUsername} = ?', // Filtro por username
      whereArgs: [username],
    );

    if (maps.isNotEmpty) return User.fromMap(maps.first);
    return null;
  }

  // Obtener todos los usuarios
  Future<List<User>> getAllUsers() async {
    final db = await _databaseHelper.database;
    final maps = await db.query(DatabaseHelper.tableUsers); // Trae todo

    // Convertimos cada resultado del mapa a un User
    return List.generate(maps.length, (i) => User.fromMap(maps[i]));
  }

  // Actualizar usuario
  Future<int> updateUser(User user) async {
    final db = await _databaseHelper.database;
    return await db.update(
      DatabaseHelper.tableUsers,
      user.toMap(), // Datos actualizados
      where: '${DatabaseHelper.columnUserId} = ?', // Filtro por ID
      whereArgs: [user.id],
    );
  }

  // Eliminar usuario
  Future<int> deleteUser(int id) async {
    final db = await _databaseHelper.database;
    return await db.delete(
      DatabaseHelper.tableUsers,
      where: '${DatabaseHelper.columnUserId} = ?', // Elimino por ID
      whereArgs: [id],
    );
  }

  // Verificar si existe por email
  Future<bool> userExistsByEmail(String email) async {
    final user = await getUserByEmail(email); // Reuso la función
    return user != null; // Si no es null, sí existe
  }

  // Verificar si existe por username
  Future<bool> userExistsByUsername(String username) async {
    final user = await getUserByUsername(username);
    return user != null;
  }

  // Validar login (correo + contraseña)
  Future<User?> validateLogin(String email, String password) async {
    final user = await getUserByEmail(email); // Busco por correo
    if (user != null && user.password.trim() == password.trim()) {
      // Si existe y la contraseña coincide, lo dejo pasar
      return user;
    }
    return null; // Si no coincide, login falló
  }
}
