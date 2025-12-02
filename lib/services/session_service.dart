import '../models/user_model.dart';
import '../repositories/user_repository.dart';

class SessionService {
  static final SessionService _instance = SessionService._internal();
  final UserRepository _userRepository = UserRepository();

  User? _currentUser;
  bool _isAuthenticated = false;

  factory SessionService() {
    return _instance;
  }

  SessionService._internal();

  // Getters
  User? get currentUser => _currentUser;
  bool get isAuthenticated => _isAuthenticated;
  int? get userId => _currentUser?.id;

  /// Iniciar sesión con email y contraseña
  Future<bool> login(String email, String password) async {
    try {
      final user = await _userRepository.validateLogin(email, password);
      if (user != null) {
        _currentUser = user;
        _isAuthenticated = true;
        return true;
      }
      return false;
    } catch (e) {
      print('Error en login: $e');
      return false;
    }
  }

  /// Registrar un nuevo usuario
  Future<bool> register({
    required String username,
    required String curp,
    required String email,
    required String password,
  }) async {
    try {
      // Verificar que el usuario no exista
      bool userExists = await _userRepository.userExistsByUsername(username);
      bool emailExists = await _userRepository.userExistsByEmail(email);

      if (userExists || emailExists) {
        return false;
      }

      // Crear nuevo usuario
      final newUser = User(
        username: username,
        curp: curp,
        email: email,
        password: password,
      );

      final userId = await _userRepository.createUser(newUser);
      if (userId > 0) {
        //
        _currentUser = newUser.copyWith(id: userId);
        _isAuthenticated = true;
        return true;
      }
      return false;
    } catch (e) {
      print('Error en registro: $e');
      return false;
    }
  }

  /// Cerrar sesión
  void logout() {
    _currentUser = null;
    _isAuthenticated = false;
  }

  /// Actualizar datos del usuario actual
  Future<bool> updateCurrentUser(User updatedUser) async {
    try {
      await _userRepository.updateUser(updatedUser);
      _currentUser = updatedUser;
      return true;
    } catch (e) {
      print('Error al actualizar usuario: $e');
      return false;
    }
  }

  /// Obtener el usuario actual de la base de datos
  Future<void> refreshCurrentUser() async {
    if (_currentUser != null) {
      final user = await _userRepository.getUserById(_currentUser!.id!);
      if (user != null) {
        _currentUser = user;
      }
    }
  }

  /// Verificar si está autenticado
  bool checkAuthentication() {
    return _isAuthenticated && _currentUser != null;
  }
}
