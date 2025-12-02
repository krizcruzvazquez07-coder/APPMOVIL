# Guía de Integración de Base de Datos - Patitas Perdidas

## 📋 Estructura Creada

Se ha implementado una base de datos local completa usando SQLite con los siguientes componentes:

### Carpetas y Archivos Creados

```
lib/
├── models/
│   ├── user_model.dart          # Modelo de usuario
│   ├── pet_model.dart           # Modelo de mascota
│   ├── report_model.dart        # Modelo de reporte
│   └── models.dart              # Exportador central
│
├── database/
│   └── database_helper.dart     # Gestor de base de datos
│
├── repositories/
│   ├── user_repository.dart     # CRUD de usuarios
│   ├── pet_repository.dart      # CRUD de mascotas
│   ├── report_repository.dart   # CRUD de reportes
│   └── repositories.dart        # Exportador central
│
├── services/
│   └── session_service.dart     # Gestor de sesión de usuario
│
├── examples/
│   └── database_examples.dart   # Ejemplos de uso
│
└── views/
    ├── register_view.dart       # ✅ Actualizada con BD
    ├── add_pet_view.dart        # ✅ Actualizada con BD
    └── reports_view.dart        # ✅ Actualizada con BD
```

## 🚀 Pasos de Implementación

### 1. **Actualizar Dependencies** ✅
Ya se ha actualizado `pubspec.yaml` con:
```yaml
dependencies:
  sqflite: ^2.3.0
  path: ^1.8.3
```

Ejecuta:
```bash
flutter pub get
```

### 2. **Cambios en Rutas (routes.dart)**

Debes actualizar las rutas para pasar el `userId` a las vistas que lo requieren:

```dart
import 'views/add_pet_view.dart';
import 'views/reports_view.dart';

// En tu clase de rutas, actualiza:
'/addPet': (context) => AddPetView(userId: getUserIdFromSession()),
'/reports': (context) => ReportsView(userId: getUserIdFromSession()),
```

### 3. **Usar SessionService en main.dart**

```dart
import 'services/session_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Inicializar base de datos si es necesario
  runApp(const MyApp());
}

// En tu widget de app, puedes usar SessionService:
final session = SessionService();
if (session.isAuthenticated) {
  // Mostrar app principal
} else {
  // Mostrar pantalla de login
}
```

## 📱 Uso por Vista

### RegisterView
Ya implementado automáticamente. Cuando el usuario se registra:
1. Se valida que username y email sean únicos
2. Se crea el usuario en la BD
3. Se muestra confirmación de éxito

### AddPetView
Requiere pasar el `userId`:
```dart
AddPetView(userId: 1) // El ID del usuario actual
```

Cuando se agrega una mascota:
1. Se validan los datos
2. Se crea el registro en la BD
3. Se vincula al usuario propietario

### ReportsView
Requiere pasar el `userId`:
```dart
ReportsView(userId: 1) // El ID del usuario actual
```

Cuando se crea un reporte:
1. Se validan los datos
2. Se crea el registro en la BD
3. Se vincula al usuario reportador

## 🔧 Operaciones Comunes

### Obtener el usuario actual
```dart
final session = SessionService();
if (session.isAuthenticated) {
  final userId = session.userId;
  final user = session.currentUser;
}
```

### Obtener mascotas de un usuario
```dart
final petRepo = PetRepository();
final pets = await petRepo.getPetsByUserId(userId);
```

### Obtener reportes sin resolver
```dart
final reportRepo = ReportRepository();
final unresolvedReports = await reportRepo.getUnresolvedReports();
```

### Buscar reportes por ubicación
```dart
final results = await reportRepo.searchReportsByLocation('Parque');
```

## 📊 Modelo de Datos

### Usuario (User)
- id (PK)
- username (UNIQUE)
- curp (UNIQUE)
- email (UNIQUE)
- password
- createdAt

### Mascota (Pet)
- id (PK)
- userId (FK → User)
- name
- breed
- color
- createdAt

### Reporte (Report)
- id (PK)
- userId (FK → User)
- petName
- location
- details
- createdAt
- isResolved

## 🔗 Relaciones

```
User (1) ─── (N) Pet
  ├─────────────├─→ name, breed, color
  │
  └─── (N) Report
       ├─────────→ petName, location, details
       └─────────→ isResolved status
```

## ⚠️ Notas Importantes

1. **Pasos pendientes que debes hacer:**
   - Actualizar `routes.dart` para pasar `userId` a AddPetView y ReportsView
   - Integrar SessionService en el flujo de login
   - Crear una vista de LoginView que también use la BD
   - Actualizar MyPetsView para mostrar mascotas de la BD
   - Actualizar ProfileView si es necesario

2. **Seguridad:**
   - Las contraseñas actualmente se guardan en texto plano (para desarrollo)
   - En producción, debes usar hash (bcrypt, argon2)
   - Implementa token JWT para sesiones más seguras

3. **Base de Datos:**
   - Ubicación: `getDatabasesPath()/patitasperdidas.db`
   - Se crea automáticamente en la primera ejecución
   - Los datos persisten entre reinicios

## 🧪 Pruebas Rápidas

Puedes usar los ejemplos en `lib/examples/database_examples.dart`:

```dart
import 'examples/database_examples.dart';

// En cualquier handler:
await DatabaseExamples.exampleCompleteUserFlow();
```

## 📚 Documentación Adicional

Ver `DATABASE_DOCUMENTATION.md` para:
- Descripción detallada de cada repositorio
- Todos los métodos disponibles
- Ejemplos de uso
- Rutas de almacenamiento

## ❓ Preguntas Comunes

**¿Cómo borro todos los datos?**
Elimina el archivo `patitasperdidas.db` de la carpeta de datos de la app.

**¿Cómo hago backup de la base de datos?**
Accede al archivo `patitasperdidas.db` usando un gestor de archivos o conecta el dispositivo a la PC.

**¿Puedo usar la BD sin SessionService?**
Sí, usa directamente los repositorios. SessionService solo es un helper.

---

**Última actualización:** 1 de diciembre de 2025
