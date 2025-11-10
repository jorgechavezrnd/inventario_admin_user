# Inventario Admin User

Aplicación móvil Flutter para gestión de usuarios y roles de un sistema de inventario backend.

## Descripción

App móvil que permite administrar usuarios con autenticación JWT y operaciones CRUD completas. Incluye protección especial para el rol `admin_manage_users`, el cual no puede ser editado ni eliminado.

## Características

- **Autenticación JWT**: Login seguro con tokens almacenados en almacenamiento seguro del dispositivo
- **Gestión de Usuarios**: Ver, crear, editar rol y eliminar usuarios
- **Control de Roles**: Solo permite crear/editar usuarios con roles `admin` o `viewer`
- **Usuario Protegido**: El usuario con rol `admin_manage_users` es único y no puede modificarse
- **Interfaz Intuitiva**: Material Design 3 con badges de colores por rol
- **Pull to Refresh**: Actualización de lista deslizando hacia abajo

## Tecnologías

- Flutter SDK 3.9.2+
- Provider para gestión de estado
- flutter_secure_storage para tokens JWT
- http para comunicación con API REST

## Inicio Rápido

```bash
# Instalar dependencias
flutter pub get

# Ejecutar en emulador/dispositivo
flutter run
```

## Credenciales de Prueba

- **Usuario**: adminusers
- **Contraseña**: adminusers123

## Backend

La app se conecta a: `http://10.0.2.2:3000` (Android Emulator) o `http://localhost:3000` (iOS Simulator/dispositivo físico)
