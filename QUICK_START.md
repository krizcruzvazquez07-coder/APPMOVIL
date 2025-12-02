# 🚀 Guía de Primera Ejecución

## Paso 1: Actualizar Dependencias

```bash
cd c:\appintegral\patitasperdidas
flutter pub get
```

## Paso 2: Copiar Contenido de ROUTES_UPDATE.dart

1. Abre `ROUTES_UPDATE.dart`
2. Copia TODO el contenido
3. Abre `lib/routes.dart`
4. Reemplaza TODO el contenido con lo copiado
5. Guarda el archivo

## Paso 3: Crear/Actualizar LoginView

Si aún no tienes una LoginView funcional con BD, aquí está:

```dart
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../repositories/repositories.dart';
import '../services/session_service.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final SessionService _sessionService = SessionService();
  bool _isLoading = false;

  Future<void> _login() async {
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor, completa todos los campos'),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      bool success = await _sessionService.login(
        _emailController.text,
        _passwordController.text,
      );

      if (!mounted) return;

      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Bienvenido!'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pushReplacementNamed(context, '/home');
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Email o contraseña incorrectos'),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: $e'),
          backgroundColor: Colors.redAccent,
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Container(
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: AppColors.light,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.2),
                  blurRadius: 8,
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Iniciar Sesión',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.accent,
                  ),
                ),
                const SizedBox(height: 30),
                TextField(
                  controller: _emailController,
                  decoration: InputDecoration(
                    labelText: 'Correo Electrónico',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  enabled: !_isLoading,
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: 'Contraseña',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  enabled: !_isLoading,
                ),
                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _login,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: _isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor:
                                  AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          )
                        : const Text(
                            'Iniciar Sesión',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ),
                const SizedBox(height: 15),
                TextButton(
                  onPressed: () =>
                      Navigator.pushReplacementNamed(context, '/register'),
                  child: const Text(
                    '¿No tienes cuenta? Regístrate',
                    style: TextStyle(color: AppColors.primary),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
```

## Paso 4: Limpiar y Construir

```bash
flutter clean
flutter pub get
flutter run
```

## Paso 5: Probar el Flujo Completo

### Primera vez (sin datos):
1. ✅ Ve a "Registrarse"
2. ✅ Completa: username, CURP, email, contraseña
3. ✅ Presiona "Registrarse"
4. ✅ Deberías ver "Registro exitoso"
5. ✅ Serás redirigido a login

### En login:
6. ✅ Ingresa el email y contraseña que acabas de crear
7. ✅ Presiona "Iniciar Sesión"
8. ✅ Deberías ver "Bienvenido!"
9. ✅ Irás a la pantalla principal

### Agregar mascota:
10. ✅ Navega a "Agregar Mascota"
11. ✅ Completa: nombre, raza, color
12. ✅ Presiona "Guardar Mascota"
13. ✅ Deberías ver "Mascota registrada correctamente"

### Ver mascotas:
14. ✅ Ve a "Mis Mascotas"
15. ✅ Deberías ver la mascota agregada

### Crear reporte:
16. ✅ Ve a "Reportar Extravío"
17. ✅ Completa: nombre mascota, ubicación, detalles
18. ✅ Presiona "Enviar Reporte"
19. ✅ Deberías ver "Reporte enviado correctamente"

## 🆘 Si Algo Falla

### Error: "Bad state: No element"
- Solución: Limpia la base de datos del emulador/dispositivo
- Android: Desinstala la app y vuelve a instalar
- iOS: Elimina el app del simulador

### Error: "path not found"
- Solución: Ejecuta `flutter pub get` nuevamente

### Error: "type '_User' is not a subtype of 'User'"
- Solución: Revisa los imports de modelos

### La app se cierra al registrar
- Solución: Verifica que hayas actualizado correctamente `routes.dart`

## 📊 Base de Datos

### Ver datos guardados
1. Android Studio → Device File Explorer
2. Navega a: `/data/data/com.example.patitasperdidas/databases/`
3. Descarga `patitasperdidas.db`
4. Abre con SQLite Browser

### Borrar datos (desarrollo)
1. Desinstala la app
2. Reinstala
3. La BD se crea nueva

## ✅ Verificación Final

Después de probar, deberías tener:
- ✅ Usuario registrado en la BD
- ✅ Al menos una mascota en la BD
- ✅ Al menos un reporte en la BD
- ✅ Sesión del usuario activa
- ✅ Navegación entre vistas funcionando

## 📞 Próximos Pasos Recomendados

1. Integrar imágenes para mascotas (agregar campo en Pet model)
2. Agregar funcionalidad de editar/eliminar mascotas
3. Mostrar lista de reportes sin resolver
4. Implementar búsqueda de reportes
5. Agregar categorías de mascotas
6. Hash de contraseñas (producción)
7. Backup/Export de datos

---

**¡Listo para empezar! 🎉**

Si todo funciona correctamente, tu app tendrá:
- ✅ Base de datos local persistente
- ✅ Usuarios con datos protegidos
- ✅ Gestión de mascotas por usuario
- ✅ Sistema de reportes de extravío
- ✅ Sesiones activas

