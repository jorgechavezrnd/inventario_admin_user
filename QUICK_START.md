# 🚀 Guía Rápida de Inicio

## ⚡ Inicio Rápido (5 minutos)

### 1️⃣ Instalar Dependencias
```bash
flutter pub get
```

### 2️⃣ Iniciar Servidor Backend (en otra terminal)
```bash
cd ../inventario_server
npm start
```
El servidor debe estar en: `http://localhost:3000`

### 3️⃣ Ejecutar la App
```bash
flutter run
```

### 4️⃣ Login
```
Usuario: adminusers
Contraseña: adminusers123
```

---

## 📱 Para Dispositivos Físicos o Emuladores

### Android Emulator
El servidor en `localhost` NO es accesible desde el emulador.

**Opción 1: Usar IP especial del emulador**
1. Edita `lib/utils/constants.dart`
2. Cambia la línea:
   ```dart
   static const String baseUrl = 'http://10.0.2.2:3000';
   ```

**Opción 2: Usar IP de tu computadora**
1. Obtén tu IP local:
   - Windows: `ipconfig` (busca IPv4 Address)
   - Mac/Linux: `ifconfig` o `ip addr`
2. Edita `lib/utils/constants.dart`:
   ```dart
   static const String baseUrl = 'http://192.168.1.XXX:3000'; // Tu IP
   ```

### Dispositivo Físico (Android/iOS)
1. Conecta tu dispositivo y computadora a la **misma red WiFi**
2. Obtén la IP de tu computadora (ver arriba)
3. Edita `lib/utils/constants.dart`:
   ```dart
   static const String baseUrl = 'http://192.168.1.XXX:3000'; // Tu IP
   ```
4. Ejecuta:
   ```bash
   flutter run
   ```

---

## 🔧 Comandos Útiles

### Ver dispositivos disponibles
```bash
flutter devices
```

### Ejecutar en dispositivo específico
```bash
flutter run -d <device-id>
```

### Ejecutar en Chrome
```bash
flutter run -d chrome
```

### Limpiar build
```bash
flutter clean
flutter pub get
```

### Ver logs en tiempo real
```bash
flutter logs
```

### Formato de código
```bash
dart format lib/
```

### Analizar código
```bash
flutter analyze
```

---

## 🐛 Solución Rápida de Problemas

### ❌ Error: "SocketException: Failed to connect"
**Problema:** No puede conectarse al servidor

**Soluciones:**
1. ✅ Verifica que el servidor esté ejecutándose (`npm start`)
2. ✅ Para Android Emulator, usa `http://10.0.2.2:3000`
3. ✅ Para dispositivo físico, usa la IP de tu PC
4. ✅ Verifica el firewall (permite puerto 3000)

### ❌ Error: "Token expirado"
**Problema:** El token JWT expiró (15 minutos)

**Solución:**
- Cierra sesión y vuelve a iniciar sesión

### ❌ Error: "No se puede eliminar este usuario"
**Problema:** Intentas eliminar usuario protegido

**Solución:**
- El usuario `admin_manage_users` NO se puede eliminar
- Solo puedes eliminar usuarios con rol `admin` o `viewer`

### ❌ Error de compilación
**Solución:**
```bash
flutter clean
flutter pub get
flutter run
```

---

## 📋 Checklist Pre-Ejecución

- [ ] ✅ Flutter SDK instalado y configurado
- [ ] ✅ Servidor backend ejecutándose en puerto 3000
- [ ] ✅ Dependencias instaladas (`flutter pub get`)
- [ ] ✅ URL del servidor configurada correctamente
- [ ] ✅ Dispositivo/emulador conectado y visible (`flutter devices`)
- [ ] ✅ Usuario `adminusers` existe en la base de datos

---

## 🎯 Primera Prueba Después de Ejecutar

1. **Login exitoso** ✅
   - Usuario: `adminusers`
   - Contraseña: `adminusers123`

2. **Ver lista de usuarios** ✅
   - Debe aparecer al menos el usuario `adminusers` con rol morado

3. **Crear usuario** ✅
   - Tap en botón "+"
   - Username: `testuser`
   - Password: `test123`
   - Rol: `viewer`

4. **Editar rol** ✅
   - Tap en icono de editar del usuario creado
   - Cambiar a `admin`

5. **Eliminar usuario** ✅
   - Tap en icono de eliminar del usuario creado
   - Confirmar eliminación

6. **Verificar usuario protegido** ✅
   - El usuario `adminusers` debe tener un candado 🔒
   - NO debe tener botones de editar/eliminar

7. **Logout** ✅
   - Tap en icono de salida
   - Debe regresar al login

---

## 🎨 Estructura de la App

```
Login → Home (Lista) → [Crear/Editar/Eliminar] → Logout
```

**Navegación:**
- Login ➡️ Home (automático al autenticar)
- Home ➡️ Crear Usuario (botón +)
- Home ➡️ Editar Rol (icono lápiz)
- Home ➡️ Eliminar (icono basura con confirmación)
- Home ➡️ Login (logout con confirmación)

---

## 💡 Tips

1. **Pull to Refresh:** Desliza hacia abajo en la lista para actualizar
2. **Validación:** Los campos se validan en tiempo real
3. **Confirmaciones:** Siempre hay confirmación antes de eliminar
4. **Errores:** Los mensajes de error aparecen en SnackBars rojos
5. **Éxito:** Los mensajes de éxito aparecen en SnackBars verdes

---

## 📞 Soporte

Si encuentras problemas:
1. Revisa los logs de la consola
2. Verifica que el servidor esté ejecutándose
3. Confirma la URL en `lib/utils/constants.dart`
4. Asegúrate de estar en la misma red (para dispositivos físicos)

---

**¡Listo para usar! 🎉**
