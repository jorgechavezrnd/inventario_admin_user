# 📱 App Flutter - Gestión de Usuarios

Aplicación móvil Flutter para gestionar usuarios y roles de un sistema de inventario backend.

## 🎯 Características

- ✅ Autenticación con JWT
- ✅ Listado de usuarios con roles y fechas
- ✅ Crear nuevos usuarios (solo roles: admin y viewer)
- ✅ Editar roles de usuarios existentes
- ✅ Eliminar usuarios
- ✅ Protección del usuario `admin_manage_users` (no editable ni eliminable)
- ✅ Pull-to-refresh para actualizar la lista
- ✅ Manejo de errores y sesiones expiradas
- ✅ Almacenamiento seguro de tokens

## 🔐 Credenciales de Acceso

```
Usuario: adminusers
Contraseña: adminusers123
Rol: admin_manage_users
```

## 🚀 Requisitos Previos

1. **Flutter SDK** instalado (versión 3.9.2 o superior)
2. **Servidor Backend** ejecutándose en `http://localhost:3000`
   - Si usas un servidor remoto, edita `lib/utils/constants.dart` y cambia el `baseUrl`

## 📦 Instalación

1. **Clonar el repositorio o tener el proyecto**

2. **Instalar dependencias:**
   ```bash
   flutter pub get
   ```

3. **Configurar la URL del servidor (opcional):**
   - Abre `lib/utils/constants.dart`
   - Cambia `baseUrl` si tu servidor no está en localhost:3000
   
   ```dart
   static const String baseUrl = 'http://TU_IP:3000'; // Para dispositivo físico
   ```

## ▶️ Ejecutar la Aplicación

### En Android/iOS:

```bash
flutter run
```

### En Chrome (Web):

```bash
flutter run -d chrome
```

### Nota para Android Emulator:
- `localhost` no funciona en emuladores Android
- Usa `http://10.0.2.2:3000` para acceder al servidor local desde el emulador
- O usa la IP local de tu computadora (ej: `http://192.168.1.100:3000`)

### Nota para dispositivos físicos:
- Asegúrate de que el dispositivo y la computadora estén en la misma red
- Usa la IP local de tu computadora (ej: `http://192.168.1.100:3000`)

## 🏗️ Estructura del Proyecto

```
lib/
├── main.dart                    # Punto de entrada, configuración de providers y rutas
├── models/                      # Modelos de datos
│   ├── user.dart               # Modelo de usuario
│   ├── auth_response.dart      # Modelos de autenticación
│   └── api_response.dart       # Modelo genérico de respuestas
├── services/                    # Servicios de backend
│   ├── api_service.dart        # Cliente HTTP para API REST
│   └── storage_service.dart    # Almacenamiento seguro de tokens
├── providers/                   # State management con Provider
│   ├── auth_provider.dart      # Gestión de autenticación
│   └── users_provider.dart     # Gestión de usuarios
├── screens/                     # Pantallas de la app
│   ├── login_screen.dart       # Pantalla de login
│   ├── home_screen.dart        # Lista de usuarios
│   ├── create_user_screen.dart # Crear usuario
│   └── edit_user_screen.dart   # Editar rol de usuario
├── widgets/                     # Widgets reutilizables
│   ├── user_card.dart          # Card de usuario
│   ├── role_badge.dart         # Badge de rol con colores
│   ├── loading_indicator.dart  # Indicador de carga
│   └── custom_text_field.dart  # TextField personalizado
└── utils/                       # Utilidades
    ├── constants.dart          # Constantes (URLs, colores, roles)
    └── validators.dart         # Validadores de formularios
```

## 🎨 Roles y Colores

| Rol | Color | Descripción | ¿Se puede editar/eliminar? |
|-----|-------|-------------|---------------------------|
| `admin` | 🔵 Azul | Administrador del inventario | ✅ Sí |
| `viewer` | 🟢 Verde | Solo lectura | ✅ Sí |
| `admin_manage_users` | 🟣 Morado | Gestión de usuarios | ❌ NO (protegido) |

## ⚠️ Restricciones Importantes

### Usuario Protegido: `admin_manage_users`

El usuario con rol `admin_manage_users` es **ÚNICO y PROTEGIDO**:

1. ❌ **NO se puede editar** su rol
2. ❌ **NO se puede eliminar**
3. ❌ **NO se pueden crear** nuevos usuarios con este rol
4. 🔒 En la UI, este usuario muestra un **icono de candado** y **NO tiene botones** de editar/eliminar

### Roles Disponibles para Crear/Editar

Al crear o editar usuarios, el dropdown de roles **solo muestra**:
- ✅ `admin` - Administrador del inventario
- ✅ `viewer` - Solo lectura

**NO** se puede seleccionar `admin_manage_users` desde la app.

## 🌐 API Endpoints Utilizados

| Método | Endpoint | Descripción |
|--------|----------|-------------|
| POST | `/auth/login` | Autenticación de usuario |
| GET | `/auth/manage/users` | Listar todos los usuarios |
| POST | `/auth/manage/users` | Crear nuevo usuario |
| PUT | `/auth/manage/users/:id/role` | Actualizar rol de usuario |
| DELETE | `/auth/manage/users/:id` | Eliminar usuario |

## 🔄 Flujo de Uso

1. **Login:**
   - Ingresa credenciales: `adminusers` / `adminusers123`
   - La app guarda el token de forma segura

2. **Listar Usuarios:**
   - Se carga automáticamente la lista al iniciar
   - Pull-to-refresh para actualizar

3. **Crear Usuario:**
   - Tap en botón flotante "+"
   - Completa formulario (usuario, contraseña, rol)
   - Solo puedes elegir: admin o viewer

4. **Editar Rol:**
   - Tap en icono de editar (lápiz) - **NO aparece en admin_manage_users**
   - Selecciona nuevo rol (admin o viewer)
   - Confirma el cambio

5. **Eliminar Usuario:**
   - Tap en icono de eliminar (basura) - **NO aparece en admin_manage_users**
   - Confirma la eliminación

6. **Logout:**
   - Tap en icono de salida (puerta) en AppBar
   - Confirma cerrar sesión

## 🛠️ Dependencias

```yaml
dependencies:
  http: ^1.1.0                          # Cliente HTTP
  provider: ^6.1.1                      # State management
  flutter_secure_storage: ^9.0.0       # Almacenamiento seguro
  flutter_spinkit: ^5.2.0              # Indicadores de carga
  intl: ^0.18.1                        # Formateo de fechas
```

## 🐛 Resolución de Problemas

### Error: "No se puede conectar al servidor"
- Verifica que el servidor backend esté ejecutándose
- Revisa la URL en `lib/utils/constants.dart`
- Para Android Emulator, usa `http://10.0.2.2:3000`
- Para dispositivo físico, usa la IP local de tu PC

### Error: "Sesión expirada"
- El token expira en 15 minutos
- Cierra sesión y vuelve a iniciar sesión

### Error: "No se puede eliminar este usuario"
- El usuario `admin_manage_users` está protegido
- No se puede eliminar usuarios con rol `admin_manage_users`

### Error al compilar en iOS
- Asegúrate de tener Xcode instalado
- Ejecuta `cd ios && pod install`

## 📱 Capturas de Funcionalidad

### Pantallas Principales:
1. **Login** - Autenticación con validación
2. **Home** - Lista de usuarios con pull-to-refresh
3. **Crear Usuario** - Formulario con dropdown de roles (solo admin/viewer)
4. **Editar Rol** - Cambiar rol (solo admin/viewer)
5. **Confirmaciones** - Dialogs antes de eliminar

## 🔐 Seguridad

- ✅ Tokens almacenados en almacenamiento seguro (Keychain en iOS, KeyStore en Android)
- ✅ Validación de formularios en cliente
- ✅ Manejo de tokens expirados con redirección a login
- ✅ Protección del usuario administrativo principal
- ✅ Timeout de peticiones (30 segundos)

## 🚀 Próximos Pasos / Mejoras Futuras

- [ ] Implementar refresh token automático
- [ ] Agregar búsqueda y filtros en lista de usuarios
- [ ] Paginación de usuarios
- [ ] Modo offline con caché local
- [ ] Biometría para login (huella/Face ID)
- [ ] Tema oscuro
- [ ] Multi-idioma (i18n)

## 📄 Licencia

Este proyecto es parte de un curso de Seguridad en Apps Web y Móviles.

## 👨‍💻 Autor

Desarrollado como parte del proyecto de Maestría en Full Stack Development.

---

**¿Necesitas ayuda?** Revisa los logs de la consola para más información sobre errores.
