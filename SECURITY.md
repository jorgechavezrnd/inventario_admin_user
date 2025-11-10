# 🔐 Características de Seguridad Implementadas

Este documento describe todas las características de seguridad implementadas en la aplicación Flutter de Gestión de Usuarios.

---

## 1. 🔑 Autenticación y Autorización

### Autenticación JWT
- ✅ Login con credenciales (username/password)
- ✅ Tokens JWT (Access Token + Refresh Token)
- ✅ Access Token enviado en header `Authorization: Bearer <token>`
- ✅ Almacenamiento seguro de tokens (Keychain/KeyStore)

### Gestión de Sesiones
- ✅ Detección automática de tokens expirados (401)
- ✅ Redirección automática a login cuando expira la sesión
- ✅ Limpieza de tokens al cerrar sesión
- ✅ Verificación de autenticación al iniciar la app

**Implementación:**
```dart
// lib/providers/auth_provider.dart
void handleTokenExpiration() {
  _currentUser = null;
  _accessToken = null;
  _storageService.clearAll();
  notifyListeners();
}
```

---

## 2. 💾 Almacenamiento Seguro

### Flutter Secure Storage
- ✅ Tokens almacenados en almacenamiento cifrado del dispositivo
- ✅ iOS: Keychain
- ✅ Android: EncryptedSharedPreferences (KeyStore)
- ✅ Datos no accesibles sin autenticación del dispositivo

**Implementación:**
```dart
// lib/services/storage_service.dart
final FlutterSecureStorage _storage = const FlutterSecureStorage();

Future<void> saveAccessToken(String token) async {
  await _storage.write(key: 'access_token', value: token);
}
```

**Datos Protegidos:**
- Access Token
- Refresh Token
- Información del usuario (username, rol)

---

## 3. 🛡️ Protección del Usuario Administrativo

### Usuario `admin_manage_users` Protegido
- ✅ NO se puede editar su rol
- ✅ NO se puede eliminar
- ✅ NO se puede crear otro usuario con este rol
- ✅ UI oculta botones de editar/eliminar para este usuario

**Implementación:**
```dart
// lib/models/user.dart
bool get isProtected => role == 'admin_manage_users';

// lib/widgets/user_card.dart
trailing: isProtected 
  ? Icon(Icons.lock, color: Colors.grey) // Solo candado
  : Row(...) // Botones de editar/eliminar
```

**Restricciones Backend:**
- Validación en servidor para prevenir bypass
- HTTP 403 si se intenta modificar/eliminar este usuario

---

## 4. ✅ Validación de Datos

### Validación Cliente (Flutter)

#### Username
- ✅ Longitud: 3-50 caracteres
- ✅ Formato: Solo alfanuméricos y guiones bajos
- ✅ Requerido

**Código:**
```dart
// lib/utils/validators.dart
static String? validateUsername(String? value) {
  if (value == null || value.isEmpty) {
    return 'El nombre de usuario es requerido';
  }
  if (value.length < 3 || value.length > 50) {
    return 'Debe tener entre 3 y 50 caracteres';
  }
  if (!RegExp(r'^[a-zA-Z0-9_]+$').hasMatch(value)) {
    return 'Solo letras, números y guiones bajos';
  }
  return null;
}
```

#### Password
- ✅ Longitud mínima: 6 caracteres
- ✅ Requerido
- ✅ Ocultado en UI (obscureText: true)

#### Roles
- ✅ Solo valores permitidos: `admin` y `viewer`
- ✅ `admin_manage_users` NO disponible en dropdown
- ✅ Validación en servidor también

---

## 5. 🌐 Seguridad de Red

### HTTP/HTTPS
- ✅ Soporte para HTTPS en producción
- ✅ HTTP permitido solo en desarrollo (NSAppTransportSecurity en iOS)
- ⚠️ **Importante:** Cambiar a HTTPS en producción

**Configuración iOS (desarrollo):**
```xml
<!-- ios/Runner/Info.plist -->
<key>NSAppTransportSecurity</key>
<dict>
    <key>NSAllowsArbitraryLoads</key>
    <true/>
</dict>
```

### Timeout de Peticiones
- ✅ Timeout: 30 segundos
- ✅ Previene cuelgues en conexiones lentas
- ✅ Manejo de errores de timeout

**Implementación:**
```dart
final response = await http.post(...)
  .timeout(AppConstants.requestTimeout);
```

### Manejo de Errores de Red
- ✅ Detección de errores de conexión (SocketException)
- ✅ Mensajes de error amigables al usuario
- ✅ No expone detalles técnicos sensibles

---

## 6. 🔒 Control de Acceso (RBAC)

### Roles Implementados

| Rol | Permisos | Protecciones |
|-----|----------|--------------|
| `admin_manage_users` | ✅ Gestión completa de usuarios | 🔒 No editable/eliminable |
| `admin` | ✅ Gestión del inventario | ✅ Editable/eliminable |
| `viewer` | ✅ Solo lectura | ✅ Editable/eliminable |

### Validación de Permisos
- ✅ Token requerido en todas las operaciones
- ✅ Backend valida permisos (doble capa)
- ✅ UI oculta opciones no permitidas
- ✅ Mensajes 403 Forbidden si se intenta bypass

---

## 7. 🎯 Prevención de Ataques

### CSRF (Cross-Site Request Forgery)
- ✅ Tokens JWT únicos por sesión
- ✅ Validación de tokens en cada petición
- ✅ Tokens no enviados en cookies (header Authorization)

### XSS (Cross-Site Scripting)
- ✅ Flutter no renderiza HTML directamente
- ✅ Validación de entrada en cliente y servidor
- ✅ No uso de `dangerouslySetInnerHTML` equivalentes

### SQL Injection
- ✅ Backend usa prepared statements (parameterized queries)
- ✅ Validación de entrada en cliente previene caracteres peligrosos

### Brute Force
- ✅ Backend bloquea cuenta tras 5 intentos fallidos
- ✅ Mensaje claro: "Cuenta bloqueada" (HTTP 423)
- ✅ Usuario debe contactar administrador

---

## 8. 📱 Seguridad de UI/UX

### Feedback Visual de Seguridad
- ✅ Icono de candado 🔒 en usuario protegido
- ✅ Contraseñas ocultas (puntos negros)
- ✅ Badges de colores por rol (azul, verde, morado)

### Confirmaciones
- ✅ Confirmar antes de eliminar usuarios
- ✅ Confirmar antes de cerrar sesión
- ✅ Confirmar antes de cambiar roles

### Mensajes de Error
- ✅ No exponen detalles sensibles
- ✅ Mensajes amigables y claros
- ✅ Diferenciación: errores de red vs errores del servidor

**Ejemplo:**
```dart
// Malo: "Database connection failed at 192.168.1.100:5432"
// Bueno: "Error de conexión. Verifica tu conexión a internet."
```

---

## 9. 🔄 Gestión de Estado Segura

### Provider Pattern
- ✅ Estado centralizado (AuthProvider, UsersProvider)
- ✅ No exposición de datos sensibles en logs
- ✅ Limpieza automática de estado al logout

### Limpieza de Datos
```dart
Future<void> logout() async {
  await _storageService.clearAll();  // Limpia tokens
  _currentUser = null;               // Limpia usuario
  _accessToken = null;               // Limpia token en memoria
  notifyListeners();                 // Actualiza UI
}
```

---

## 10. 🧪 Buenas Prácticas de Seguridad

### Código
- ✅ Constantes para valores sensibles (no hardcoded)
- ✅ Separación de concerns (services, providers, screens)
- ✅ Validación en múltiples capas (UI, cliente, servidor)

### Dependencias
- ✅ Paquetes oficiales de Flutter
- ✅ `flutter_secure_storage` para almacenamiento seguro
- ✅ `http` oficial para peticiones

### Logs
- ✅ No se loguean tokens ni contraseñas
- ✅ Errores genéricos en producción
- ✅ Detalles técnicos solo en debug

---

## 📋 Checklist de Seguridad

### ✅ Implementado
- [x] Autenticación JWT
- [x] Almacenamiento seguro de tokens
- [x] Validación de entrada (username, password, role)
- [x] Protección de usuario administrativo
- [x] Manejo de sesiones expiradas
- [x] Timeout de peticiones
- [x] Confirmaciones antes de acciones destructivas
- [x] UI oculta opciones no permitidas
- [x] No exposición de información sensible
- [x] Limpieza de datos al logout

### ⚠️ Pendiente para Producción
- [ ] Cambiar a HTTPS (TLS/SSL)
- [ ] Implementar refresh token automático
- [ ] Añadir rate limiting en cliente
- [ ] Implementar certificado pinning
- [ ] Ofuscar código (ProGuard en Android)
- [ ] Añadir biometría (huella/Face ID)
- [ ] Logging remoto seguro (crashlytics)
- [ ] Penetration testing

---

## 🚀 Recomendaciones para Producción

1. **HTTPS Obligatorio:**
   ```dart
   static const String baseUrl = 'https://api.tudominio.com';
   ```

2. **Remover NSAppTransportSecurity:**
   - Eliminar de `ios/Runner/Info.plist` en producción

3. **Ofuscación:**
   ```bash
   flutter build apk --obfuscate --split-debug-info=build/debug-info
   ```

4. **Variables de Entorno:**
   - No hardcodear URLs en código
   - Usar `flutter_dotenv` o similar

5. **Monitoreo:**
   - Implementar Firebase Crashlytics
   - Logs de errores (sin información sensible)

6. **Testing de Seguridad:**
   - Penetration testing
   - Análisis de código estático (SAST)
   - Dependency checking

---

## 🔍 Auditoría de Seguridad

### Última Revisión: 2025-11-07

| Aspecto | Estado | Notas |
|---------|--------|-------|
| Autenticación | ✅ Seguro | JWT implementado correctamente |
| Almacenamiento | ✅ Seguro | Flutter Secure Storage usado |
| Validación | ✅ Seguro | Doble capa (cliente + servidor) |
| Autorización | ✅ Seguro | RBAC implementado |
| Red | ⚠️ HTTP | Cambiar a HTTPS en producción |
| UI/UX | ✅ Seguro | Confirmaciones y feedback adecuados |
| Logs | ✅ Seguro | No expone información sensible |

---

## 📞 Contacto de Seguridad

Si encuentras alguna vulnerabilidad de seguridad, por favor reporta a:
- Email: [tu-email@ejemplo.com]
- No publiques vulnerabilidades públicamente

---

**Documento de Seguridad - Versión 1.0**  
*Última actualización: Noviembre 7, 2025*
