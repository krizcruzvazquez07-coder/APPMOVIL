import 'package:flutter/material.dart';
import '../models/models.dart';
import '../repositories/repositories.dart';

/// Ejemplo completo de cómo usar la base de datos
/// Este archivo es una referencia de implementación
class DatabaseExamples {
  // Instancias de repositorios
  static final UserRepository _userRepo = UserRepository();
  static final PetRepository _petRepo = PetRepository();
  static final ReportRepository _reportRepo = ReportRepository();

  // ==================== USUARIOS ====================

  /// Ejemplo: Crear un nuevo usuario (desde RegisterView)
  static Future<void> exampleCreateUser() async {
    try {
      final newUser = User(
        username: 'juan_perez',
        curp: 'JUAP920315HDFRNN09',
        email: 'juan@email.com',
        password: '123456789',
      );

      final userId = await _userRepo.createUser(newUser);
      print('Usuario creado con ID: $userId');
    } catch (e) {
      print('Error al crear usuario: $e');
    }
  }

  /// Ejemplo: Validar login
  static Future<void> exampleLoginUser() async {
    try {
      final user = await _userRepo.validateLogin(
        'juan@email.com',
        'miContraseña123',
      );

      if (user != null) {
        print('Login exitoso: ${user.username}');
        // Usar user.id para la sesión actual
      } else {
        print('Credenciales inválidas');
      }
    } catch (e) {
      print('Error al iniciar sesión: $e');
    }
  }

  /// Ejemplo: Obtener un usuario por email
  static Future<void> exampleGetUserByEmail() async {
    try {
      final user = await _userRepo.getUserByEmail('juan@email.com');
      if (user != null) {
        print('Usuario encontrado: ${user.username}');
      } else {
        print('Usuario no encontrado');
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  /// Ejemplo: Actualizar datos del usuario
  static Future<void> exampleUpdateUser() async {
    try {
      final user = await _userRepo.getUserByEmail('juan@email.com');
      if (user != null) {
        final updatedUser = user.copyWith(password: 'newPassword456');
        await _userRepo.updateUser(updatedUser);
        print('Usuario actualizado');
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  // ==================== MASCOTAS ====================

  /// Ejemplo: Registrar una nueva mascota (desde AddPetView)
  static Future<void> exampleCreatePet(int userId) async {
    try {
      final newPet = Pet(
        userId: userId,
        name: 'Rocky',
        breed: 'Labrador Retriever',
        color: 'Marrón oscuro',
      );

      final petId = await _petRepo.createPet(newPet);
      print('Mascota registrada con ID: $petId');
    } catch (e) {
      print('Error al registrar mascota: $e');
    }
  }

  /// Ejemplo: Obtener todas las mascotas de un usuario
  static Future<void> exampleGetUserPets(int userId) async {
    try {
      final pets = await _petRepo.getPetsByUserId(userId);
      print('Mascotas del usuario: ${pets.length}');
      for (var pet in pets) {
        print('- ${pet.name} (${pet.breed})');
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  /// Ejemplo: Obtener mascotas recientes
  static Future<void> exampleGetRecentPets() async {
    try {
      final recentPets = await _petRepo.getRecentPets(5);
      print('Últimas 5 mascotas registradas: ${recentPets.length}');
    } catch (e) {
      print('Error: $e');
    }
  }

  /// Ejemplo: Actualizar información de mascota
  static Future<void> exampleUpdatePet(int petId) async {
    try {
      final pet = await _petRepo.getPetById(petId);
      if (pet != null) {
        final updatedPet = pet.copyWith(color: 'Marrón claro');
        await _petRepo.updatePet(updatedPet);
        print('Mascota actualizada');
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  /// Ejemplo: Contar mascotas de un usuario
  static Future<void> exampleCountUserPets(int userId) async {
    try {
      final count = await _petRepo.countPetsByUserId(userId);
      print('El usuario tiene $count mascota(s)');
    } catch (e) {
      print('Error: $e');
    }
  }

  // ==================== REPORTES ====================

  /// Ejemplo: Crear un nuevo reporte (desde ReportsView)
  static Future<void> exampleCreateReport(int userId) async {
    try {
      final newReport = Report(
        userId: userId,
        petName: 'Rocky',
        location: 'Parque Central, Calle 5 entre 10 y 15',
        details:
            'Se escapó el 15 de diciembre. Lleva collar azul. Si lo ves, por favor contactar.',
      );

      final reportId = await _reportRepo.createReport(newReport);
      print('Reporte creado con ID: $reportId');
    } catch (e) {
      print('Error al crear reporte: $e');
    }
  }

  /// Ejemplo: Obtener reportes sin resolver
  static Future<void> exampleGetUnresolvedReports() async {
    try {
      final reports = await _reportRepo.getUnresolvedReports();
      print('Reportes sin resolver: ${reports.length}');
      for (var report in reports) {
        print('- ${report.petName} en ${report.location}');
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  /// Ejemplo: Obtener reportes de un usuario
  static Future<void> exampleGetUserReports(int userId) async {
    try {
      final reports = await _reportRepo.getReportsByUserId(userId);
      print('Reportes del usuario: ${reports.length}');
    } catch (e) {
      print('Error: $e');
    }
  }

  /// Ejemplo: Buscar reportes por ubicación
  static Future<void> exampleSearchReportsByLocation() async {
    try {
      final reports = await _reportRepo.searchReportsByLocation('Parque');
      print('Reportes encontrados en ubicación: ${reports.length}');
    } catch (e) {
      print('Error: $e');
    }
  }

  /// Ejemplo: Marcar un reporte como resuelto
  static Future<void> exampleMarkReportAsResolved(int reportId) async {
    try {
      await _reportRepo.markAsResolved(reportId);
      print('Reporte marcado como resuelto');
    } catch (e) {
      print('Error: $e');
    }
  }

  /// Ejemplo: Contar reportes sin resolver
  static Future<void> exampleCountUnresolvedReports() async {
    try {
      final count = await _reportRepo.countUnresolvedReports();
      print('Reportes sin resolver: $count');
    } catch (e) {
      print('Error: $e');
    }
  }

  /// Ejemplo: Obtener reportes recientes
  static Future<void> exampleGetRecentReports() async {
    try {
      final recentReports = await _reportRepo.getRecentReports(10);
      print('Últimos 10 reportes: ${recentReports.length}');
    } catch (e) {
      print('Error: $e');
    }
  }

  // ==================== FLUJO COMPLETO DE USUARIO ====================

  /// Ejemplo: Flujo completo de un usuario nuevo
  static Future<void> exampleCompleteUserFlow() async {
    try {
      // 1. Registrar usuario
      final newUser = User(
        username: 'maria_garcia',
        curp: 'MARG960520HDFRNR08',
        email: 'maria@email.com',
        password: 'secure123',
      );

      final userId = await _userRepo.createUser(newUser);
      print('✓ Usuario registrado: $userId');

      // 2. Agregar mascotas
      final pet1 = Pet(
        userId: userId,
        name: 'Bella',
        breed: 'Golden Retriever',
        color: 'Dorado',
      );

      final pet2 = Pet(
        userId: userId,
        name: 'Max',
        breed: 'Pastor Alemán',
        color: 'Negro y marrón',
      );

      await _petRepo.createPet(pet1);
      await _petRepo.createPet(pet2);
      print('✓ Mascotas registradas');

      // 3. Crear un reporte
      final report = Report(
        userId: userId,
        petName: 'Bella',
        location: 'Barrio San Martín',
        details: 'Se escapó durante una tormenta',
      );

      await _reportRepo.createReport(report);
      print('✓ Reporte creado');

      // 4. Consultar datos
      final userPets = await _petRepo.getPetsByUserId(userId);
      final unresolvedReports = await _reportRepo.getUnresolvedReportsByUserId(
        userId,
      );

      print('\n--- Resumen del usuario ---');
      print('Mascotas: ${userPets.length}');
      print('Reportes sin resolver: ${unresolvedReports.length}');
    } catch (e) {
      print('Error en el flujo completo: $e');
    }
  }
}
