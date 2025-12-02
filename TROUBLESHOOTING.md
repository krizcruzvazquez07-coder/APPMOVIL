# 🆘 Solución de Problemas - Base de Datos

## Errores Comunes y Soluciones

### 1. ❌ Error: "Bad state: No element" al acceder a datos

**Síntoma:** La app se cierra cuando intentas acceder a datos de usuario

**Causa:** SessionService no tiene usuario autenticado

**Solución:**
```dart
// ❌ Incorrecto
int userId = SessionService().userId!; // Crash si es null

// ✅ Correcto
int? userId = SessionService().userId;
if (userId != null) {
  // Usar userId
} else {
  // Redirigir a login
  Navigator.pushReplacementNamed(context, '/login');
}
```

---

### 2. ❌ Error: "type 'String' is not a subtype of 'int'"

**Síntoma:** Error al guardar o recuperar datos

**Causa:** Tipo de dato incorrecto en el modelo

**Solución:**
```dart
// En fromMap(), asegúrate de hacer cast correcto:
id: map['id'] as int?,        // ✅ Int
name: map['name'] as String,  // ✅ String
isResolved: (map['isResolved'] as int) == 1,  // ✅ Boolean from int
```

---

### 3. ❌ Error: "no such table: users"

**Síntoma:** Crash al intentar usar repositorios

**Causa:** Base de datos no inicializada

**Solución:**
```dart
// Asegúrate de que DatabaseHelper está siendo usado:
final db = await DatabaseHelper().database;
```

---

### 4. ❌ Error: "database is locked"

**Síntoma:** Operaciones de BD lentas o timeout

**Causa:** Normal en desarrollo, múltiples accesos simultáneos

**Solución:**
```dart
// Esperar antes de realizar la siguiente operación:
await _petRepository.createPet(pet);
Future.delayed(Duration(milliseconds: 100), () {
  // Siguiente operación
});
```

---

### 5. ❌ La app se cierra al presionar "Registrarse"

**Síntoma:** RegisterView crashea cuando guardas usuario

**Causa:** Posible problema con importaciones o errores no capturados

**Solución:**
```dart
// Revisa que tengas estos imports:
import '../models/models.dart';
import '../repositories/repositories.dart';

// Y captura excepciones:
try {
  final newUser = User(...);
  await _userRepository.createUser(newUser);
} catch (e) {
  print('Error completo: $e');  // Verá el error real
}
```

---

### 6. ❌ Error: "The method 'createUser' doesn't exist"

**Síntoma:** UserRepository no reconoce métodos

**Causa:** Archivo no importado correctamente

**Solución:**
```dart
// ❌ Incorrecto
import 'user_repository.dart';

// ✅ Correcto
import '../repositories/repositories.dart';
// O
import '../repositories/user_repository.dart';
```

---

### 7. ❌ Los datos no se guardan entre sesiones

**Síntoma:** Al reiniciar la app, los datos desaparecen

**Causa:** Puede ser intencional si limpias al cerrar

**Solución:**
```dart
// En main.dart, no hagas:
// ❌ DatabaseHelper().closeDatabase(); // ← Borra los datos

// Déjalo abierto para persistencia
```

---

### 8. ❌ Error: "UNIQUE constraint failed: users.email"

**Síntoma:** No puedes registrar usuario con email que ya existe

**Causa:** Este es el comportamiento esperado (feature, no bug)

**Solución:**
```dart
// Valida antes de crear:
bool exists = await userRepository.userExistsByEmail(email);
if (exists) {
  showErrorDialog('El email ya está registrado');
  return;
}
```

---

### 9. ❌ La sesión se pierde al cambiar de vista

**Síntoma:** SessionService().userId es null después de navegar

**Causa:** SessionService es Singleton pero puede ser reinicializado

**Solución:**
```dart
// ✅ Usar siempre SessionService() singleton:
final session = SessionService(); // Siempre devuelve la misma instancia

// NO hagas:
// ❌ SessionService newInstance = SessionService(); // Incorrecto, es lo mismo
```

---

### 10. ❌ Error: "Null check operator used on null value"

**Síntoma:** Usuario aparece null en algún lugar

**Causa:** No validaste que user no sea null

**Solución:**
```dart
// ❌ Incorrecto
User user = await _userRepository.getUserById(id)!;

// ✅ Correcto
User? user = await _userRepository.getUserById(id);
if (user != null) {
  // Usar user
} else {
  print('Usuario no encontrado');
}
```

---

## 🔧 Herramientas de Debugging

### Ver la base de datos en Android Studio

1. Abre Android Studio
2. Ve a: `View → Tool Windows → Device File Explorer`
3. Navega a: `/data/data/com.example.patitasperdidas/databases/`
4. Descarga `patitasperdidas.db`
5. Abre con: SQLite Browser, DB Browser for SQLite, o VsCode extension

### Ver logs en consola

```dart
// Agrega esto en los repositorios para debugging:
print('Usuario creado: ${result}');
print('Datos guardados: ${user.toMap()}');
```

### Limpiar base de datos completamente

```bash
# Android:
adb shell pm clear com.example.patitasperdidas

# O simplemente desinstalar y reinstalar la app
flutter clean
flutter run
```

---

## 📋 Checklist de Debugging

Si algo falla, verifica en orden:

- [ ] ¿Ejecutaste `flutter pub get`?
- [ ] ¿Actualizar `routes.dart`?
- [ ] ¿Hay errores en la consola (red text)?
- [ ] ¿Usuario está autenticado (SessionService.isAuthenticated)?
- [ ] ¿userId no es null?
- [ ] ¿Imports son correctos?
- [ ] ¿try-catch captura el error real?
- [ ] ¿Base de datos inicializada?
- [ ] ¿Modelos tienen typos?

---

## 🚀 Testing Rápido

### Test 1: ¿Funciona el registro?
```dart
// En main.dart, agrega temporalmente:
DatabaseExamples.exampleCreateUser();
```

### Test 2: ¿Funciona login?
```dart
DatabaseExamples.exampleLoginUser();
```

### Test 3: ¿Funciona BD?
```dart
DatabaseExamples.exampleCompleteUserFlow();
```

---

## 📞 Cuando Necesitas Ayuda

Proporciona:
1. **Mensaje de error exacto** (copiar de console)
2. **Línea de código donde falla**
3. **Último cambio que hiciste**
4. **Versión de Flutter** (`flutter --version`)

---

## 🔒 Verificación de Seguridad

- [ ] ¿Las contraseñas no se loguean en consola?
- [ ] ¿La BD está encriptada? (opcional pero recomendado)
- [ ] ¿Los datos sensibles se borran al logout?
- [ ] ¿No hay credenciales en el código fuente?

---

## 💡 Consejos de Optimización

### Para mejorar rendimiento:

```dart
// Usar índices en búsquedas frecuentes:
// En DatabaseHelper._onCreate():
await db.execute(
  'CREATE INDEX idx_user_email ON users(email)'
);

// Usar batch para múltiples operaciones:
Batch batch = db.batch();
batch.insert('table1', data1);
batch.insert('table2', data2);
await batch.commit();
```

---

## 📊 Monitoreo

### Para monitorear uso de BD:

```dart
// Agregar en consola:
print('Usuarios: ${await _userRepository.getAllUsers().length}');
print('Mascotas: ${await _petRepository.getAllPets().length}');
print('Reportes: ${await _reportRepository.getAllReports().length}');
```

---

**Última actualización:** 1 de diciembre de 2025

