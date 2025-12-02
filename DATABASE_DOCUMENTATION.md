# Base de Datos - Patitas Perdidas

## Estructura

Se ha implementado una solución de base de datos local usando **SQLite** con el paquete `sqflite` y `path` para el manejo de rutas.

### Componentes

#### 1. **Modelos de Datos** (`lib/models/`)

- **User** (`user_model.dart`): Modelo para usuarios del sistema
  - `id`: ID único (autoincremento)
  - `username`: Nombre de usuario único
  - `curp`: CURP único
  - `email`: Correo electrónico único
  - `password`: Contraseña
  - `createdAt`: Fecha de creación

- **Pet** (`pet_model.dart`): Modelo para mascotas registradas
  - `id`: ID único (autoincremento)
  - `userId`: ID del usuario propietario (relación foránea)
  - `name`: Nombre de la mascota
  - `breed`: Raza
  - `color`: Color
  - `createdAt`: Fecha de creación

- **Report** (`report_model.dart`): Modelo para reportes de extravío
  - `id`: ID único (autoincremento)
  - `userId`: ID del usuario que reporta (relación foránea)
  - `petName`: Nombre de la mascota extraviada
  - `location`: Última ubicación conocida
  - `details`: Detalles del extravío
  - `createdAt`: Fecha de creación
  - `isResolved`: Estado del reporte (0 = sin resolver, 1 = resuelto)

#### 2. **Helper de Base de Datos** (`lib/database/database_helper.dart`)

Gestiona:
- Inicialización de la base de datos
- Creación de tablas
- Relaciones entre tablas (Foreign Keys)
- Patrón Singleton para instancia única

#### 3. **Repositorios** (`lib/repositories/`)

Cada repositorio implementa operaciones CRUD:

- **UserRepository** (`user_repository.dart`)
  - `createUser()`: Crear nuevo usuario
  - `getUserById()`: Obtener por ID
  - `getUserByEmail()`: Obtener por correo
  - `getUserByUsername()`: Obtener por nombre de usuario
  - `validateLogin()`: Validar credenciales
  - `userExistsByEmail()`: Verificar si existe por correo
  - `userExistsByUsername()`: Verificar si existe por usuario
  - `updateUser()`: Actualizar datos
  - `deleteUser()`: Eliminar usuario

- **PetRepository** (`pet_repository.dart`)
  - `createPet()`: Crear mascota
  - `getPetById()`: Obtener por ID
  - `getPetsByUserId()`: Obtener mascotas de un usuario
  - `getAllPets()`: Obtener todas las mascotas
  - `updatePet()`: Actualizar mascota
  - `deletePet()`: Eliminar mascota
  - `countPetsByUserId()`: Contar mascotas de usuario
  - `getRecentPets()`: Obtener mascotas recientes

- **ReportRepository** (`report_repository.dart`)
  - `createReport()`: Crear reporte
  - `getReportById()`: Obtener por ID
  - `getReportsByUserId()`: Obtener reportes de un usuario
  - `getUnresolvedReports()`: Obtener reportes sin resolver
  - `updateReport()`: Actualizar reporte
  - `markAsResolved()`: Marcar como resuelto
  - `deleteReport()`: Eliminar reporte
  - `searchReportsByLocation()`: Buscar por ubicación
  - `getRecentReports()`: Obtener reportes recientes

### Vistas Actualizadas

Las siguientes vistas se han actualizado para usar la base de datos:

1. **RegisterView** (`lib/views/register_view.dart`)
   - Guarda nuevos usuarios en la base de datos
   - Valida que username y email sean únicos
   - Muestra estados de carga

2. **AddPetView** (`lib/views/add_pet_view.dart`)
   - Requiere `userId` como parámetro
   - Guarda mascotas en la base de datos
   - Vinculada al usuario propietario

3. **ReportsView** (`lib/views/reports_view.dart`)
   - Requiere `userId` como parámetro
   - Guarda reportes de extravío
   - Vinculada al usuario reportador

## Instalación

Asegúrate de haber actualizado el `pubspec.yaml` con las dependencias:

```yaml
dependencies:
  sqflite: ^2.3.0
  path: ^1.8.3
```

Luego ejecuta:
```bash
flutter pub get
```

## Uso Básico

### Registrar un usuario
```dart
final userRepo = UserRepository();
final newUser = User(
  username: 'usuario123',
  curp: 'ABC123456',
  email: 'usuario@email.com',
  password: 'contraseña',
);
final userId = await userRepo.createUser(newUser);
```

### Registrar una mascota
```dart
final petRepo = PetRepository();
final newPet = Pet(
  userId: userId,
  name: 'Rocky',
  breed: 'Labrador',
  color: 'Marrón',
);
await petRepo.createPet(newPet);
```

### Crear un reporte
```dart
final reportRepo = ReportRepository();
final report = Report(
  userId: userId,
  petName: 'Rocky',
  location: 'Calle Principal, Apt 5',
  details: 'Se escapó el 15 de diciembre...',
);
await reportRepo.createReport(report);
```

## Rutas de Datos

La base de datos se guarda en:
- **Android/iOS**: `getDatabasesPath()` (gerenciada por el sistema)
- **Archivo**: `patitasperdidas.db`

## Relaciones

```
Users (1) -----> (N) Pets
  |
  +-----> (N) Reports
```

Cuando se elimina un usuario, se eliminan en cascada todas sus mascotas y reportes (ON DELETE CASCADE).
