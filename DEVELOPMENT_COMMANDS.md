# 🛠️ Comandos Útiles para Desarrollo

## 📱 Ejecutar la Aplicación

### Ver dispositivos disponibles
```bash
flutter devices
```

### Ejecutar en dispositivo/emulador específico
```bash
flutter run -d <device-id>
```

### Ejecutar en Chrome (Web)
```bash
flutter run -d chrome
```

### Ejecutar en Android Emulator
```bash
flutter run -d emulator-5554
```

### Ejecutar en modo release (más rápido)
```bash
flutter run --release
```

### Ejecutar con hot reload deshabilitado
```bash
flutter run --no-hot-reload
```

---

## 🧹 Mantenimiento

### Limpiar proyecto
```bash
flutter clean
```

### Obtener dependencias
```bash
flutter pub get
```

### Actualizar dependencias
```bash
flutter pub upgrade
```

### Ver dependencias desactualizadas
```bash
flutter pub outdated
```

### Limpiar y reinstalar
```bash
flutter clean ; flutter pub get
```

---

## 🔍 Análisis de Código

### Analizar código (linting)
```bash
flutter analyze
```

### Formatear código
```bash
dart format lib/
```

### Formatear archivo específico
```bash
dart format lib/main.dart
```

### Formatear y sobrescribir
```bash
dart format lib/ --output=write
```

---

## 📊 Información del Proyecto

### Ver versión de Flutter
```bash
flutter --version
```

### Ver información del SDK
```bash
flutter doctor
```

### Ver información detallada
```bash
flutter doctor -v
```

### Ver canales disponibles
```bash
flutter channel
```

---

## 🐛 Debug y Logs

### Ver logs en tiempo real
```bash
flutter logs
```

### Limpiar logs
```bash
flutter logs --clear
```

### Capturar screenshot
```bash
flutter screenshot
```

### Inspeccionar widgets
```bash
flutter widget-tree
```

---

## 🏗️ Build (Compilación)

### Build APK (Android)
```bash
flutter build apk
```

### Build APK dividido por ABI
```bash
flutter build apk --split-per-abi
```

### Build App Bundle (Android)
```bash
flutter build appbundle
```

### Build iOS
```bash
flutter build ios
```

### Build Web
```bash
flutter build web
```

### Build con ofuscación
```bash
flutter build apk --obfuscate --split-debug-info=build/debug-info
```

---

## 🧪 Testing

### Ejecutar todos los tests
```bash
flutter test
```

### Ejecutar test específico
```bash
flutter test test/widget_test.dart
```

### Ejecutar tests con coverage
```bash
flutter test --coverage
```

### Ver reporte de coverage
```bash
genhtml coverage/lcov.info -o coverage/html
```

---

## 🔧 Herramientas

### Abrir DevTools
```bash
flutter pub global activate devtools
flutter pub global run devtools
```

### Inspeccionar rendimiento
```bash
flutter run --profile
```

### Analizar tamaño de la app
```bash
flutter build apk --analyze-size
```

---

## 📦 Gestión de Dependencias

### Agregar dependencia
```bash
flutter pub add nombre_paquete
```

### Agregar dependencia de desarrollo
```bash
flutter pub add dev:nombre_paquete
```

### Remover dependencia
```bash
flutter pub remove nombre_paquete
```

### Actualizar dependencia específica
```bash
flutter pub upgrade nombre_paquete
```

---

## 🔄 Gestión de Versiones

### Crear release tag
```bash
git tag -a v1.0.0 -m "Primera versión"
git push origin v1.0.0
```

### Ver versión actual en pubspec.yaml
```bash
grep version pubspec.yaml
```

### Cambiar versión (manual)
Editar `pubspec.yaml`:
```yaml
version: 1.0.1+2  # version+build_number
```

---

## 🌐 Web (Específico)

### Ejecutar con puerto específico
```bash
flutter run -d chrome --web-port=8080
```

### Build web con renderer específico
```bash
flutter build web --web-renderer canvaskit
flutter build web --web-renderer html
```

---

## 📱 Android (Específico)

### Instalar APK directamente
```bash
flutter install
```

### Generar signing key
```bash
keytool -genkey -v -keystore ~/key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias key
```

### Ver logs de Android
```bash
adb logcat | grep flutter
```

### Limpiar cache de Gradle
```bash
cd android
./gradlew clean
cd ..
```

---

## 🍎 iOS (Específico)

### Instalar pods
```bash
cd ios
pod install
cd ..
```

### Limpiar pods
```bash
cd ios
pod deintegrate
pod install
cd ..
```

### Abrir proyecto en Xcode
```bash
open ios/Runner.xcworkspace
```

---

## 🔥 Desarrollo Rápido

### Hot Reload (r en terminal)
```
r  - Hot reload
R  - Hot restart
h  - Help
q  - Quit
```

### Watch y reload automático
```bash
flutter run --hot
```

---

## 💾 Backup del Proyecto

### Crear backup (sin node_modules)
```bash
# En el directorio padre
tar -czf inventario_admin_user_backup.tar.gz inventario_admin_user/ --exclude=node_modules --exclude=build --exclude=.dart_tool
```

---

## 🚀 CI/CD (GitHub Actions ejemplo)

### Archivo `.github/workflows/flutter.yml`
```yaml
name: Flutter CI

on: [push, pull_request]

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
    - uses: actions/checkout@v2
    - uses: subosito/flutter-action@v2
      with:
        flutter-version: '3.9.2'
    - run: flutter pub get
    - run: flutter analyze
    - run: flutter test
    - run: flutter build apk
```

---

## 📊 Monitoreo de Rendimiento

### Analizar tiempo de build
```bash
flutter build apk --verbose
```

### Ver tamaño de widgets
```bash
flutter run --profile --trace-skia
```

### Analizar uso de memoria
```bash
flutter run --profile
# Luego en DevTools: Memory tab
```

---

## 🔐 Seguridad

### Verificar permisos (Android)
```bash
grep "uses-permission" android/app/src/main/AndroidManifest.xml
```

### Analizar dependencias vulnerables
```bash
flutter pub outdated
```

### Ofuscar código ProGuard (Android)
Editar `android/app/build.gradle`:
```gradle
buildTypes {
    release {
        shrinkResources true
        minifyEnabled true
        proguardFiles getDefaultProguardFile('proguard-android.txt'), 'proguard-rules.pro'
    }
}
```

---

## 📝 Scripts Útiles (package.json en proyecto)

Crear `scripts.sh`:
```bash
#!/bin/bash

# Limpiar y reinstalar
alias fl-clean="flutter clean && flutter pub get"

# Ejecutar en dispositivo
alias fl-run="flutter run"

# Analizar código
alias fl-analyze="flutter analyze"

# Build APK
alias fl-build="flutter build apk --release"

# Ver logs
alias fl-logs="flutter logs"
```

---

## 🎯 Atajos de Teclado (VS Code)

- `Ctrl + Shift + P` - Command Palette
- `F5` - Debug
- `Ctrl + F5` - Run without debugging
- `Shift + F5` - Stop debugging
- `Ctrl + Shift + .` - Hot reload
- `Ctrl + Shift + R` - Hot restart

---

## 📞 Soporte y Recursos

### Documentación oficial
- Flutter: https://flutter.dev/docs
- Dart: https://dart.dev/guides

### Comandos de ayuda
```bash
flutter help
flutter help run
flutter help build
```

---

**Guarda este archivo como referencia rápida durante el desarrollo! 🚀**

*Última actualización: Noviembre 7, 2025*
