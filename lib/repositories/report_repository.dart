import 'package:sqflite/sqflite.dart';
import '../models/report_model.dart';
import '/database/database_helper.dart';

class ReportRepository {
  final DatabaseHelper _databaseHelper = DatabaseHelper();

  // Crear un nuevo reporte
  // Aquí básicamente metemos un nuevo registro a la tabla reports.
  // Si ya existe uno igual, lo reemplaza (por el conflictAlgorithm).
  Future<int> createReport(Report report) async {
    final db = await _databaseHelper.database;
    return await db.insert(
      DatabaseHelper.tableReports,
      report.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Obtener reporte por ID
  // Esto busca un reporte según su id. Si lo encuentra, lo convierte a objeto Report.
  Future<Report?> getReportById(int id) async {
    final db = await _databaseHelper.database;
    final maps = await db.query(
      DatabaseHelper.tableReports,
      where: '${DatabaseHelper.columnReportId} = ?',
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      return Report.fromMap(maps.first); // Aquí ya tenemos el reporte listo.
    }
    return null; // Si no se encuentra, regresamos null.
  }

  // Obtener todos los reportes de un usuario
  // Filtramos por el userId, así obtenemos solo los reportes creados por ese usuario.
  Future<List<Report>> getReportsByUserId(int userId) async {
    final db = await _databaseHelper.database;
    final maps = await db.query(
      DatabaseHelper.tableReports,
      where: '${DatabaseHelper.columnReportUserId} = ?',
      whereArgs: [userId],
      orderBy:
          '${DatabaseHelper.columnReportCreatedAt} DESC', // Los más recientes primero.
    );

    return List.generate(maps.length, (i) => Report.fromMap(maps[i]));
  }

  // Obtener todos los reportes
  // Sin filtros, nos trae todos los reportes de toda la app.
  Future<List<Report>> getAllReports() async {
    final db = await _databaseHelper.database;
    final maps = await db.query(
      DatabaseHelper.tableReports,
      orderBy: '${DatabaseHelper.columnReportCreatedAt} DESC',
    );

    return List.generate(maps.length, (i) => Report.fromMap(maps[i]));
  }

  // Obtener reportes sin resolver
  // Aquí solo queremos los reportes
  Future<List<Report>> getUnresolvedReports() async {
    final db = await _databaseHelper.database;
    final maps = await db.query(
      DatabaseHelper.tableReports,
      where: '${DatabaseHelper.columnReportIsResolved} = 0',
      orderBy: '${DatabaseHelper.columnReportCreatedAt} DESC',
    );

    return List.generate(maps.length, (i) => Report.fromMap(maps[i]));
  }

  // Obtener reportes sin resolver de un usuario específico
  Future<List<Report>> getUnresolvedReportsByUserId(int userId) async {
    final db = await _databaseHelper.database;
    final maps = await db.query(
      DatabaseHelper.tableReports,
      where:
          '${DatabaseHelper.columnReportUserId} = ? AND ${DatabaseHelper.columnReportIsResolved} = 0',
      whereArgs: [userId],
      orderBy:
          '${DatabaseHelper.columnReportCreatedAt} DESC', // Igual, más recientes arriba.
    );

    return List.generate(maps.length, (i) => Report.fromMap(maps[i]));
  }

  // Actualizar reporte
  // Aquí actualizamos cualquier campo del reporte usando su id.
  Future<int> updateReport(Report report) async {
    final db = await _databaseHelper.database;
    return await db.update(
      DatabaseHelper.tableReports,
      report.toMap(),
      where: '${DatabaseHelper.columnReportId} = ?',
      whereArgs: [report.id],
    );
  }

  // Marcar reporte como resuelto
  Future<int> markAsResolved(int reportId) async {
    final db = await _databaseHelper.database;
    return await db.update(
      DatabaseHelper.tableReports,
      {DatabaseHelper.columnReportIsResolved: 1},
      where: '${DatabaseHelper.columnReportId} = ?',
      whereArgs: [reportId],
    );
  }

  // Eliminar reporte
  // Esto borra el reporte por ID. O sea, lo quita totalmente de la BD.
  Future<int> deleteReport(int id) async {
    final db = await _databaseHelper.database;
    return await db.delete(
      DatabaseHelper.tableReports,
      where: '${DatabaseHelper.columnReportId} = ?',
      whereArgs: [id],
    );
  }

  // Contar reportes sin resolver
  // Esto saca cuántos reportes hay pendientes. Muy útil para notificaciones
  Future<int> countUnresolvedReports() async {
    final db = await _databaseHelper.database;
    final result = await db.rawQuery(
      'SELECT COUNT(*) as count FROM ${DatabaseHelper.tableReports} WHERE ${DatabaseHelper.columnReportIsResolved} = 0',
    );

    return Sqflite.firstIntValue(result) ?? 0;
  }

  // Buscar reportes por ubicación
  //
  Future<List<Report>> searchReportsByLocation(String location) async {
    final db = await _databaseHelper.database;
    final maps = await db.query(
      DatabaseHelper.tableReports,
      where:
          '${DatabaseHelper.columnReportLocation} LIKE ? OR ${DatabaseHelper.columnReportDetails} LIKE ?',
      whereArgs: ['%$location%', '%$location%'], // Búsqueda parcial.
      orderBy: '${DatabaseHelper.columnReportCreatedAt} DESC',
    );

    return List.generate(maps.length, (i) => Report.fromMap(maps[i]));
  }

  // Obtener reportes recientes
  // Para mostrar los reportes más recientes en alguna sección de la app.
  Future<List<Report>> getRecentReports(int limit) async {
    final db = await _databaseHelper.database;
    final maps = await db.query(
      DatabaseHelper.tableReports,
      orderBy: '${DatabaseHelper.columnReportCreatedAt} DESC',
      limit: limit,
    );

    return List.generate(maps.length, (i) => Report.fromMap(maps[i]));
  }
}
