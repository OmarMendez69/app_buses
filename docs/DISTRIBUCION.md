# Distribución del APK

Ficha de entrega de **Camiones Dolores**: dónde se publica, cómo se firma, ficha técnica y permisos.

> Los campos marcados con ✏️ se llenan con los datos reales de la compilación publicada (los comandos para obtenerlos están en la sección 5).

---

## 1. Canales de distribución

| Canal | Tipo | Enlace | Estado |
| --- | --- | --- | --- |
| **Uptodown** | Tienda independiente reconocida | ✏️ `https://camiones-dolores.uptodown.com/android` | ✏️ En revisión / Publicada |
| **itch.io** | Plataforma independiente reconocida | ✏️ `https://TU-USUARIO.itch.io/camiones-dolores` | Publicada |
| GitHub Releases | Repositorio del código fuente (complementario) | [Releases](../../../releases/latest) | Publicada |

**Por qué Uptodown:** es una tienda independiente con revisión editorial, perfil de desarrollador verificado y publicación gratuita. El APK que distribuye es exactamente el que firmamos con nuestro keystore. Como no es la tienda oficial, el usuario debe permitir "instalar apps de orígenes desconocidos" o usar la app de Uptodown.

**Integridad:** el SHA-256 del certificado de firma (sección 3) permite a cualquiera comprobar que el APK descargado lo firmamos nosotros y no fue modificado.

---

## 2. Ficha técnica

| Campo | Valor |
| --- | --- |
| Nombre de la app | **Camiones Dolores** |
| Nombre del paquete (`applicationId`) | `mx.dolores.camiones` |
| Versión (`versionName`) | `1.0.0` |
| Código de versión (`versionCode`) | `1` en `pubspec.yaml`. El APK `arm64-v8a` lleva `2001`, porque Flutter suma 2000 por arquitectura al separar los APK. |
| Fecha de compilación | 5 de diciembre de 2026, 16:26 (hora del centro de México) |
| Tipo de compilación | **Release** (`flutter build apk --release`), código reducido con R8 |
| Versión mínima de Android (`minSdk`) | **API 24 (Android 7.0)**. Definida en `android/app/build.gradle.kts`: `minSdk = maxOf(flutter.minSdkVersion, 23)`; Flutter fija 24. |
| Versión objetivo (`targetSdk`) | API 36 (Android 16) |
| Arquitecturas | `arm64-v8a` (APK recomendado) y universal (`armeabi-v7a`, `arm64-v8a`, `x86_64`) |
| Tamaño | 21.5 MB (arm64-v8a) · 60.5 MB (universal) |
| Framework | Flutter 3.x / Dart 3 |
| Desarrolladores | Jesús Omar Méndez Enríquez · Jesua Emmanuel Rico Pacheco |

---

## 3. Firma digital (keystore)

La app se firma con un **keystore propio de release**, no con la clave de debug.

| Campo | Valor |
| --- | --- |
| Archivo | `camiones-dolores-release.jks` (fuera del repositorio) |
| Tipo | JKS |
| Alias | `camiones` |
| Algoritmo | RSA 2048 bits, firma SHA384withRSA |
| Validez | 10 000 días |
| Titular (DN) | `CN=Jesus Omar Mendez Enriquez, OU=TSU Desarrollo de Software Multiplataforma, O=UTNG, L=Dolores Hidalgo, ST=Guanajuato, C=MX` |
| **SHA-256 del certificado** | `6855dd0881e865aa467b18e7f7b2fef9b33492abeb3e57a73b9c48d442b25b87` |
| SHA-1 del certificado | `381519195136ad441bff4109322d818ef067f5c0` |
| Esquema de firma | APK Signature Scheme v2 (verificado con `apksigner`) |
| SHA-256 del archivo APK (arm64-v8a) | `066979C58A9894A0413EE7BE7B80F86381B2429C0082EA86F5A3214AC9883E62` |
| SHA-256 del archivo APK (universal) | `A23696B396892031227B6298AE3B9CB8A6129CC6100922769C0B00549C1DEBE9` |

**Cómo se configuró:**
- `android/key.properties` guarda la ruta del keystore y sus contraseñas. Está en `.gitignore` y **no se sube al repositorio**.
- `android/app/build.gradle.kts` lee ese archivo y firma el `release` con `signingConfigs.release`.
- El keystore y sus contraseñas están respaldados fuera del repositorio: sin ellos no se podrían publicar actualizaciones con la misma firma.

**Verificar la firma de un APK descargado** (con `apksigner`, de las build-tools del Android SDK):
```bash
apksigner verify --print-certs -v app-arm64-v8a-release.apk
```
Debe decir `Verified using v2 scheme (APK Signature Scheme v2): true` y el `certificate SHA-256 digest` debe coincidir con el de la tabla. El APK se firma con el esquema v2 (el moderno, válido desde Android 7); por eso `keytool -printcert -jarfile` no lo reconoce: esa herramienta solo lee la firma v1 de archivos `.jar`.

---

## 4. Permisos declarados y su justificación

Permisos que declara `android/app/src/main/AndroidManifest.xml`. Todos corresponden a una función visible de la app.

| Permiso | Para qué lo usa la app | ¿Se pide al usuario? |
| --- | --- | --- |
| `INTERNET` | Consultar rutas, horarios y avisos (Supabase), descargar el mapa (OpenStreetMap), calcular caminatas y recibir notificaciones. | No (permiso normal) |
| `ACCESS_FINE_LOCATION` | Ubicarte en el mapa, mostrar rutas y paradas cercanas, usar tu posición como origen del viaje y la alarma "avísame cuando llegue", que necesita precisión para avisar 300 m antes de la bajada. | **Sí**, al usar esas funciones; la app funciona si se rechaza |
| `ACCESS_COARSE_LOCATION` | Lo exige Android junto con el anterior; permite al usuario dar solo ubicación aproximada. | Sí (mismo diálogo) |
| `FOREGROUND_SERVICE` | Mantener activo el seguimiento del viaje con la pantalla apagada, mostrando una notificación fija de "Viaje en curso". | No |
| `FOREGROUND_SERVICE_LOCATION` | Tipo de servicio en primer plano que exige Android 14+ para usar la ubicación dentro de ese servicio. Solo corre mientras hay un viaje activo y se apaga solo al llegar o a las 2 horas. | No |
| `WAKE_LOCK` | Evitar que el teléfono suspenda el seguimiento durante el viaje y entregar las notificaciones push a tiempo. | No |
| `POST_NOTIFICATIONS` | Mostrar avisos de cambios en rutas, último camión, recordatorios de viajes guardados y la alarma de bajada (Android 13+). | **Sí** |
| `VIBRATE` | Vibrar al llegar cerca de tu bajada. | No |
| `RECEIVE_BOOT_COMPLETED` | Volver a programar los recordatorios (último camión, viajes guardados) después de reiniciar el teléfono. | No |

**Agregados por las librerías al compilar** (no están en nuestro manifest; aparecen en el APK final):

| Permiso | Lo agrega | Para qué |
| --- | --- | --- |
| `ACCESS_NETWORK_STATE` | Firebase Cloud Messaging | Saber si hay conexión antes de registrar el teléfono para recibir notificaciones. Solo consulta el estado de la red; no ve qué se navega. |
| `com.google.android.c2dm.permission.RECEIVE` | Firebase Cloud Messaging | Recibir las notificaciones push de los avisos de servicio. |
| `mx.dolores.camiones.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION` | AndroidX (librería base de Android) | Permiso interno de la propia app, nivel *signature*: impide que otras apps envíen mensajes a sus receptores internos. Es una medida de seguridad y no se le pide al usuario. |

**Permisos que la app NO usa:** ubicación en segundo plano (`ACCESS_BACKGROUND_LOCATION`), cámara, micrófono, contactos, SMS, llamadas, almacenamiento completo ni accesibilidad.

- **Fotos de las unidades:** el admin las elige con el selector de fotos del sistema, que no requiere permiso.
- **Importar archivos GPX:** usa el selector de archivos del sistema, que tampoco requiere permiso.

> La lista final se comprobó sobre el APK publicado con `aapt dump badging` (sección 5): son estos 12 permisos y ninguno más.

---

## 5. Comandos para llenar esta ficha (Windows, PowerShell)


**Compilar los APK de release:**
```powershell
flutter build apk --release --split-per-abi --dart-define-from-file=config.json
flutter build apk --release --dart-define-from-file=config.json
```

**SHA-256 de los archivos:**
```powershell
Get-FileHash build\app\outputs\flutter-apk\app-arm64-v8a-release.apk -Algorithm SHA256
Get-FileHash build\app\outputs\flutter-apk\app-release.apk -Algorithm SHA256
```

**SHA-256 del certificado de firma:**
```powershell
$bt = Get-ChildItem "$env:LOCALAPPDATA\Android\Sdk\build-tools" | Sort-Object Name | Select-Object -Last 1
& "$($bt.FullName)\apksigner.bat" verify --print-certs -v build\app\outputs\flutter-apk\app-arm64-v8a-release.apk
```

**Versión, `minSdk`, `targetSdk` y permisos finales del APK:**
```powershell
$bt = Get-ChildItem "$env:LOCALAPPDATA\Android\Sdk\build-tools" | Sort-Object Name | Select-Object -Last 1
& "$($bt.FullName)\aapt.exe" dump badging build\app\outputs\flutter-apk\app-arm64-v8a-release.apk | Select-String "package:|sdkVersion|targetSdkVersion|uses-permission"
```

---

## 6. Política de privacidad

[docs/PRIVACIDAD.md](PRIVACIDAD.md)
