import 'package:sqflite/sqflite.dart';
import '../models/pet_model.dart';
import '/database/database_helper.dart';

class PetRepository {
  final DatabaseHelper _databaseHelper = DatabaseHelper();
  // Este helper es el que maneja la conexión con SQLite.

  // Crear una nueva mascota
  Future<int> createPet(Pet pet) async {
    final db = await _databaseHelper.database; // Abrimos la BD
    return await db.insert(
      DatabaseHelper.tablePets, // Insertamos en la tabla de mascotas
      pet.toMap(), // Convertimos la mascota a mapa
      conflictAlgorithm: ConflictAlgorithm.replace,
      // Si hay conflicto (por ID), la reemplaza.
    );
  }

  // Obtener mascota por ID
  Future<Pet?> getPetById(int id) async {
    final db = await _databaseHelper.database;
    final maps = await db.query(
      DatabaseHelper.tablePets, // Consulta la tabla pets
      where: '${DatabaseHelper.columnPetId} = ?', // Filtro por ID
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      return Pet.fromMap(maps.first); // Si existe, la convierto a Pet
    }
    return null; // Si no, regreso null
  }

  // Obtener todas las mascotas que pertenecen a un usuario
  Future<List<Pet>> getPetsByUserId(int userId) async {
    final db = await _databaseHelper.database;
    final maps = await db.query(
      DatabaseHelper.tablePets,
      where:
          '${DatabaseHelper.columnPetUserId} = ?', // Filtro por ID de usuario
      whereArgs: [userId],
      orderBy: '${DatabaseHelper.columnPetCreatedAt} DESC',
      // Ordenamos de la más nueva a la más vieja
    );

    return List.generate(maps.length, (i) => Pet.fromMap(maps[i]));
  }

  // Obtener todas las mascotas del sistema
  Future<List<Pet>> getAllPets() async {
    final db = await _databaseHelper.database;
    final maps = await db.query(
      DatabaseHelper.tablePets,
      orderBy: '${DatabaseHelper.columnPetCreatedAt} DESC',
      // Igual, ordenadas por fecha
    );

    return List.generate(maps.length, (i) => Pet.fromMap(maps[i]));
  }

  // Actualizar mascota
  Future<int> updatePet(Pet pet) async {
    final db = await _databaseHelper.database;
    return await db.update(
      DatabaseHelper.tablePets,
      pet.toMap(), // Datos actualizados
      where:
          '${DatabaseHelper.columnPetId} = ?', // Filtro para saber cuál editar
      whereArgs: [pet.id],
    );
  }

  // Eliminar mascota por ID
  Future<int> deletePet(int id) async {
    final db = await _databaseHelper.database;
    return await db.delete(
      DatabaseHelper.tablePets,
      where: '${DatabaseHelper.columnPetId} = ?', // Elimina solo esa mascota
      whereArgs: [id],
    );
  }

  // Eliminar todas las mascotas que pertenecen a un usuario
  Future<int> deletePetsByUserId(int userId) async {
    final db = await _databaseHelper.database;
    return await db.delete(
      DatabaseHelper.tablePets,
      where: '${DatabaseHelper.columnPetUserId} = ?', // Borra por usuario
      whereArgs: [userId],
    );
  }

  // Contar cuántas mascotas tiene un usuario
  Future<int> countPetsByUserId(int userId) async {
    final db = await _databaseHelper.database;
    final result = await db.rawQuery(
      'SELECT COUNT(*) as count FROM ${DatabaseHelper.tablePets} WHERE ${DatabaseHelper.columnPetUserId} = ?',
      [userId],
    );

    return Sqflite.firstIntValue(result) ?? 0; // Regresa el conteo o 0
  }

  // Obtener mascotas más recientes (ej. para el home)
  Future<List<Pet>> getRecentPets(int limit) async {
    final db = await _databaseHelper.database;
    final maps = await db.query(
      DatabaseHelper.tablePets,
      orderBy: '${DatabaseHelper.columnPetCreatedAt} DESC',
      limit: limit, // Límite de cuántas quieres
    );

    return List.generate(maps.length, (i) => Pet.fromMap(maps[i]));
  }
}
