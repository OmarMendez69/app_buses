<div align="center">

<img src="assets/icono/icono.png" alt="Ícono de Camiones Dolores" width="120"/>

# Camiones Dolores

**Sistema de Información de Transporte de Dolores Hidalgo, Gto.**

Qué camión te lleva, dónde tomarlo, dónde bajarte, cada cuánto pasa y si hoy hay algún cambio.

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3-0175C2?logo=dart&logoColor=white)
![Supabase](https://img.shields.io/badge/Supabase-PostgreSQL-3ECF8E?logo=supabase&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-Cloud%20Messaging-FFCA28?logo=firebase&logoColor=black)
![Android](https://img.shields.io/badge/Android-7.0%2B-3DDC84?logo=android&logoColor=white)
![Versión](https://img.shields.io/badge/versi%C3%B3n-1.0.0-E53935)

<!-- PENDIENTE (Uptodown): cambiar este botón por el enlace real -->
[![Descargar en Uptodown](https://img.shields.io/badge/Descargar-Uptodown-1B9AF7?style=for-the-badge&logo=android&logoColor=white)](https://camiones-dolores.uptodown.com/android)
[![Descargar en itch.io](https://img.shields.io/badge/Descargar-itch.io-FA5C5C?style=for-the-badge&logo=itchdotio&logoColor=white)](https://omar-mendez.itch.io/ruta-dh)
[![GitHub Releases](https://img.shields.io/badge/GitHub-Releases-24292F?style=for-the-badge&logo=github&logoColor=white)](https://github.com/OmarMendez69/app_buses/releases/latest)

[![Video de navegación](https://img.shields.io/badge/Video-Navegaci%C3%B3n-FF0000?style=for-the-badge&logo=youtube&logoColor=white)](https://www.youtube.com/watch?v=P3-__Ilz4bk)
[![Video del código](https://img.shields.io/badge/Video-C%C3%B3digo-FF0000?style=for-the-badge&logo=youtube&logoColor=white)](https://www.youtube.com/watch?v=mJoAcglz0Q4)
[![Manual de usuario](https://img.shields.io/badge/Manual-de%20usuario-E53935?style=for-the-badge&logo=readthedocs&logoColor=white)](#manual-de-usuario)
[![Encuesta](https://img.shields.io/badge/Encuesta-resultados-6E40C9?style=for-the-badge&logo=googleforms&logoColor=white)](https://docs.google.com/forms/d/e/1FAIpQLScPAy57eVhZYtUn7WI0fzV48Vqq43Uw4g1pfQoTxPaA8a6ncQ/viewanalytics)

</div>

---

<table>
<tr>
<td><b>Materia</b></td><td>Aplicaciones Móviles · Grupo GTID243 · UTNG</td>
</tr>
<tr>
<td><b>Equipo</b></td><td>Jesús Omar Méndez Enríquez (<a href="https://github.com/OmarMendez69">@OmarMendez69</a>) · Jesua Emmanuel Rico Pacheco (<a href="https://github.com/Pit-Zzahot">@Pit-Zzahot</a>)</td>
</tr>
<tr>
<td><b>Profesor</b></td><td>Anastacio Rodríguez García</td>
</tr>
</table>

## Contenido

| Proyecto | Uso | Validación | Desarrollo |
| --- | --- | --- | --- |
| [Propósito](#propósito) | [Descarga](#descarga) | [Video del cliente](#validación-con-el-cliente) | [Requisitos](#requisitos) |
| [Videos](#videos) | [Manual de usuario](#manual-de-usuario) | [Carta de agradecimiento](#carta-de-agradecimiento) | [Ejecutar el proyecto](#ejecutar-el-proyecto-desde-el-código) |
| [Capturas](#capturas) | [Problemas comunes](#problemas-comunes) | [Encuesta de satisfacción](#encuesta-de-satisfacción) | [Arquitectura](#arquitectura) |
| [Funciones](#funciones) | | | [Estructura y documentación](#estructura-del-repositorio) |

---

## Propósito

En Dolores Hidalgo no hay información pública y confiable del transporte urbano. Las rutas se conocen de boca en boca, los horarios cambian y los desvíos no se avisan. Las unidades no tienen GPS, así que una app que prometa "llega en 5 minutos" estaría inventando.

Camiones Dolores es un **sistema de información de transporte**:

- **Datos verificables.** Rutas, paradas y horarios los captura la administración; cada dato tiene su fuente.
- **Rangos honestos.** Muestra frecuencias ("cada 10 a 15 min") y tiempos como rango, nunca una hora exacta de llegada.
- **Avisos oficiales al instante.** Cualquier cambio de ruta llega como notificación a quien la sigue.
- **La comunidad informa, no decide.** Los reportes de los usuarios se ven, pero no cambian rutas ni horarios. El administrador los revisa y, si los confirma, los publica como aviso oficial.
- **Funciona sin cuenta y sin internet** con los datos guardados en el teléfono.

---

## Videos

Clic en cualquier imagen para abrir el video en YouTube.

<table>
<tr>
<td align="center" width="33%">
<a href="https://www.youtube.com/watch?v=P3-__Ilz4bk"><img src="https://img.youtube.com/vi/P3-__Ilz4bk/hqdefault.jpg" alt="Video de navegación"/></a>
<br/><b>Navegación de la app</b>
<br/><sub>Recorrido por los tres perfiles: visitante, usuario y administrador.</sub>
</td>
<td align="center" width="33%">
<!-- PENDIENTE (video validación): cambiar href e imagen por el video real -->
<a href="https://www.youtube.com/watch?v=ID_VIDEO_VALIDACION"><img src="docs/img/video_validacion.png" alt="Video de validación con el cliente"/></a>
<br/><b>Validación con el cliente</b>
<br/><sub>El cliente usa la app y da su opinión.</sub>
</td>
<td align="center" width="33%">
<a href="https://www.youtube.com/watch?v=mJoAcglz0Q4"><img src="https://img.youtube.com/vi/mJoAcglz0Q4/hqdefault.jpg" alt="Video de explicación del código"/></a>
<br/><b>Explicación del código</b>
<br/><sub>Recorrido por la arquitectura y el código en Visual Studio Code.</sub>
</td>
</tr>
</table>

---

## Descarga

<div align="center">

[![Descargar APK arm64](https://img.shields.io/badge/Descargar%20APK-arm64%20%C2%B7%2021.5%20MB-3DDC84?style=for-the-badge&logo=android&logoColor=white)](https://github.com/OmarMendez69/app_buses/releases/latest/download/camiones-dolores-arm64.apk)
[![Descargar APK universal](https://img.shields.io/badge/Descargar%20APK-universal%20%C2%B7%2060.5%20MB-24292F?style=for-the-badge&logo=android&logoColor=white)](https://github.com/OmarMendez69/app_buses/releases/latest/download/camiones-dolores-universal.apk)

<sub>Descarga directa de la última versión publicada en GitHub Releases.</sub>

</div>

| Canal | Tipo | Enlace | Estado |
| --- | --- | --- | --- |
| **GitHub Releases** | Repositorio del código | [Versión 1.0.0](https://github.com/OmarMendez69/app_buses/releases/latest) | Publicada |
| **Uptodown** | Tienda independiente | <!-- PENDIENTE (Uptodown) --> [camiones-dolores.uptodown.com](https://camiones-dolores.uptodown.com/android) | Publicada |
| **itch.io** | Plataforma independiente | [omar-mendez.itch.io/ruta-dh](https://omar-mendez.itch.io/ruta-dh) | Publicada |

**Qué APK elegir:** el **arm64** sirve para casi cualquier teléfono de los últimos años. Si no se instala, usa el **universal**.

**Verificar que el APK es original:** está firmado con un keystore propio. Compara el SHA-256 del certificado con el publicado en la [ficha de distribución](docs/DISTRIBUCION.md#3-firma-digital-keystore) o en las notas de la versión.

---

## Capturas

<table>
<tr>
<td align="center"><img src="docs/capturas/01-Inicio.jpg" width="200" alt="Inicio con mapa"/><br/><sub>Inicio con mapa</sub></td>
<td align="center"><img src="docs/capturas/02-ruta.jpg" width="200" alt="Detalle de ruta"/><br/><sub>Detalle de ruta</sub></td>
<td align="center"><img src="docs/capturas/03-planificador.png" width="200" alt="Planificador"/><br/><sub>Planificador</sub></td>
</tr>
<tr>
<td align="center"><img src="docs/capturas/04-viaje.jpg" width="200" alt="Viaje en curso"/><br/><sub>Viaje en curso</sub></td>
<td align="center"><img src="docs/capturas/05-tablon.jpg" width="200" alt="Tablón"/><br/><sub>Tablón</sub></td>
<td align="center"><img src="docs/capturas/06-admin.jpg" width="200" alt="Panel de administración"/><br/><sub>Panel de administración</sub></td>
</tr>
</table>

---

## Funciones

La app tiene tres perfiles, cada uno con su propia pantalla principal.

| Perfil | Pantalla principal | Qué puede hacer |
| --- | --- | --- |
| Visitante (sin cuenta) | Rutas disponibles | Consultar rutas, paradas, horarios y hora pico; planear viajes; seguir rutas y recibir avisos; leer el tablón. |
| Usuario | Mapa con rutas cercanas | Todo lo anterior, más reportar, publicar y comentar en el tablón, guardar viajes con recordatorio y recibir el aviso de último camión. |
| Administrador | Panel de administración | Gestionar rutas, recorridos, paradas, horarios, lugares, avisos y días especiales; revisar reportes, moderar el tablón y administrar usuarios. |

<details>
<summary><b>Ver todas las funciones</b></summary>

### Consultar y planear
- Mapa con las rutas y paradas cercanas a ti.
- Estado del servicio actualizado cada minuto: "En servicio, cada 10 a 15 min" o "Terminó por hoy, mañana inicia 6:00".
- Detalle de ruta: recorrido en el mapa, paradas en orden, horario por tipo de día, tarifas y cómo reconocer el camión.
- Planificador de viaje con rutas directas o con un transbordo, tramos a pie por calles reales y tiempo como rango. Funciona sin internet.
- "¿Qué rutas pasan por aquí?" desde cualquier punto del mapa.
- Hora pico: horarios de alta demanda según las entradas y salidas de escuelas, cambios de turno y tianguis cerca de la ruta.

### Durante el viaje
- "Avísame cuando llegue": sigue tu posición con el GPS del teléfono y vibra 300 m antes de tu bajada. La ubicación no sale del teléfono.
- Compartir el viaje por WhatsApp u otra app.

### Avisos
- Avisos oficiales con notificación al instante: desvíos, suspensiones y cambios de horario.
- Aviso de último camión y recordatorios de viajes guardados.

### Comunidad
- Tablón con dos pestañas: Reportes (retraso, unidad llena, desvío, no pasó, incidente; visibles 6 horas) y Comunidad (preguntas, objetos perdidos).
- Comentarios, votos de "útil" y denuncias. Con 3 denuncias el contenido se oculta solo.

### Administración
- Editor de recorrido: trazado sobre el mapa o importado desde un archivo GPX, y paradas en orden.
- Lista de pasos para publicar una ruta: no deja activarla si le falta trazado, paradas u horario.
- Reportes de la comunidad agrupados por ruta, con botón para convertirlos en aviso oficial.
- Moderación, usuarios y bitácora de cambios.

### Extras
- Widget de Android con tus rutas.
- Español e inglés.

</details>

---

## Manual de usuario

### Instalación

1. Descarga el APK desde [GitHub Releases](https://github.com/OmarMendez69/app_buses/releases/latest), [Uptodown](https://camiones-dolores.uptodown.com/android) o [itch.io](https://omar-mendez.itch.io/ruta-dh).
2. Ábrelo en el teléfono. Si Android lo pide, permite **instalar apps de orígenes desconocidos**.
3. Si aparece Play Protect, toca **Más detalles** y luego **Instalar de todos modos**. Aparece porque la app no viene de Play Store.
4. Al abrir la app por primera vez descarga las rutas. Después funciona aunque no tengas internet.

### Primeros pasos

En la pantalla de inicio puedes elegir:

| Opción | Para qué |
| --- | --- |
| **Entrar como visitante** | Consultar rutas, planear viajes y recibir avisos sin crear cuenta. |
| **¿No tienes cuenta? Regístrate** | Crear una cuenta con nombre, correo y contraseña. Llega un correo para confirmarla. |
| **Entrar** | Iniciar sesión. Si olvidaste la contraseña, escribe tu correo y toca **Recuperar contraseña**. |

La barra de abajo cambia según el perfil:

- **Visitante:** Rutas · Planificar · Tablón. La campana de arriba muestra los avisos sin leer.
- **Usuario:** Inicio · Rutas · Planificar · Tablón · Perfil.
- **Administrador:** entra directo al panel de administración.

<details>
<summary><b>Visitante y usuario: guía paso a paso</b></summary>

#### Consultar una ruta
1. Ve a **Rutas** y escribe en **Buscar ruta**, o toca una de la lista.
2. En el detalle verás el recorrido en el mapa, las paradas en orden, el horario por tipo de día, el pasaje y **Cómo reconocerlo** (letrero y color de la unidad).
3. Toca una parada para ver qué otras rutas pasan por ahí y **Cómo llegar caminando**.

#### Recibir avisos de una ruta
1. Abre la ruta y toca **Avisarme si esta ruta cambia**.
2. Te llegará una notificación cuando haya un desvío, una suspensión o un cambio de horario.
3. Para dejar de recibirlos, toca **dejar de seguir** en la misma ruta.

#### Planear un viaje
1. Ve a **Planificar** o toca **¿A dónde vas?** en el inicio.
2. Elige el **Origen**: **Usar mi ubicación**, **Elegir en el mapa** o escribe un lugar, parada o dirección.
3. Elige el **Destino** de la misma forma. Con **Invertir** cambias origen y destino.
4. La app muestra las opciones: **Directo** o **1 transbordo**, con el tramo a pie, dónde subir (**Sube en**), dónde bajar (**Bájate en**) y el **Tiempo total aproximado**.

#### Que te avise cuando llegues
1. En la opción de viaje, toca **Iniciar viaje y avisarme al llegar**.
2. El teléfono vibra y muestra **¡Prepárate! Tu bajada está a menos de 300 m.**
3. Si tu viaje tiene transbordo, toca **Ya tomé la...** cuando subas al segundo camión.
4. El seguimiento se apaga solo al llegar o después de 2 horas. También puedes tocar **Terminar viaje**.
5. Con **Compartir mi viaje** mandas por WhatsApp qué camión tomaste y dónde vas.

La ubicación solo se usa en tu teléfono mientras el viaje está activo. No se envía a ningún servidor.

#### Otras consultas
- **¿Qué rutas pasan por aquí?:** toca un punto del mapa y la app lista las rutas que pasan cerca.
- **Hora pico:** horarios del día con más gente, por escuelas, cambios de turno o tianguis.
- **Avisos:** la campana muestra los avisos vigentes de la ciudad y de las rutas que sigues.

#### Funciones con cuenta

**Guardar un viaje frecuente**
1. Después de planear un viaje, toca **Guardar como viaje frecuente**.
2. Ponle nombre (ej. Casa → UTNG), elige los días y la hora en **Llegar antes de**.
3. Toca **Guardar y activar recordatorio**. La app te avisa a qué hora salir.
4. Tus viajes están en **Perfil > Viajes guardados y recordatorios**. Mantén presionado uno para borrarlo.

**Reportar algo de una ruta**
1. Toca **Reportar** en el mapa de inicio, o **Reportar algo de esta ruta** en el detalle.
2. Elige qué pasa (retraso, unidad llena, desvío, no pasó, incidente) y, si quieres, la parada.
3. Toca **Enviar reporte**. Otros usuarios lo verán durante 6 horas y un administrador lo revisará.

**Tablón de la comunidad**
- En **Tablón > Comunidad** toca **Nueva publicación** para preguntar algo o avisar de un objeto perdido.
- Puedes comentar, marcar como **Útil** o **Denunciar** contenido falso u ofensivo.
- Las publicaciones de la comunidad no son información oficial.

**Perfil y ajustes**
- **Notificaciones:** elige si recibes avisos de las rutas que sigues, avisos generales y el **Aviso de último camión**.
- **Idioma:** español o inglés.
- **Cuenta:** cambiar nombre, correo o contraseña.
- **Datos:** **Borrar datos guardados en el teléfono** descarga las rutas de nuevo.
- **Eliminar mi cuenta** borra tu perfil, tus rutas seguidas y tus viajes. Tus publicaciones quedan como "Usuario eliminado".

</details>

<details>
<summary><b>Administrador: guía paso a paso</b></summary>

#### Panel de administración
Al entrar se ven las rutas activas, los reportes de las últimas 24 horas, las denuncias pendientes y las rutas que llevan más de 90 días sin revisarse. Desde el menú se llega a cada sección. Con **Ver la app como usuario** se revisa cómo la ve el público.

#### Publicar una ruta nueva
1. Toca **Nueva ruta** y llena nombre, letrero, color en el mapa, tarifas, concesionario y **Cómo reconocer la unidad**. Toca **Guardar ruta**.
2. En **Trazado y paradas** dibuja el recorrido con **Trazar** sobre el mapa, o usa **Importar GPX** con un archivo grabado en campo. Agrega las paradas y toca **Ordenar según el trazado**.
3. En **Horario** agrega franjas por tipo de día (L–V, Sábado, Dom/fest.) con su frecuencia. **Copiar a otro tipo de día** ahorra repetirlas.
4. La lista **Pasos para publicar la ruta** marca lo que falta. Cuando todo esté completo, toca **Activar la ruta** y ya la ve el público.

#### Publicar un aviso
1. Ve a **Avisos de servicio** y toca **Nuevo aviso**.
2. Elige el tipo, la ruta (o **General (toda la ciudad)**), las paradas afectadas y la vigencia.
3. Toca **Publicar aviso**. Llega como notificación a quien sigue esa ruta.

#### Revisar reportes de la comunidad
1. En **Reportes de la comunidad** los reportes se agrupan por ruta, con el número de personas que reportaron.
2. Si son falsos o spam, toca **Ocultar**.
3. Si son ciertos, toca **Publicar aviso oficial**: el formulario del aviso se llena solo con la ruta y el tipo.

#### Moderación y usuarios
- **Moderación del tablón:** cada publicación denunciada se puede **Mantener visible** u **Ocultar**.
- **Usuarios:** busca por nombre o correo para **Suspender cuenta**, **Reactivar cuenta** o **Hacer administrador**.
- **Paradas**, **Lugares** y **Días especiales** (festivos y fiestas locales) se administran en sus secciones.
- **Bitácora:** registro de todos los cambios hechos por los administradores.

</details>

### Problemas comunes

| Problema | Solución |
| --- | --- |
| La app tarda mucho o dice "No se pudo conectar con el servidor" | Algunas redes WiFi escolares bloquean el servidor. Usa datos móviles. |
| No vibra al llegar a mi bajada | Da permiso de ubicación y notificaciones. En Xiaomi y otras marcas, quita la app del ahorro de batería. |
| No me llegan los avisos | Revisa que la ruta tenga **Avisarme si esta ruta cambia** activado y que las notificaciones estén permitidas. |
| El teléfono no deja instalar el APK | Permite instalar apps de orígenes desconocidos. En Xiaomi también activa **Instalar vía USB** si lo instalas con cable. |
| Veo rutas viejas | **Perfil > Borrar datos guardados en el teléfono** descarga todo de nuevo. |

---

## Validación con el cliente

La app se probó con el cliente para confirmar que resuelve su necesidad. Esta sección reúne la evidencia.

### Video de validación

<div align="center">

<!-- PENDIENTE (video validación): cambiar href e imagen. Imagen: https://img.youtube.com/vi/ID_DEL_VIDEO/hqdefault.jpg -->
<a href="https://www.youtube.com/watch?v=ID_VIDEO_VALIDACION"><img src="docs/img/video_validacion.png" width="560" alt="Video de validación con el cliente"/></a>

<!-- PENDIENTE (video validación): cambiar el enlace del botón -->
[![Ver en YouTube](https://img.shields.io/badge/Ver%20en-YouTube-FF0000?style=for-the-badge&logo=youtube&logoColor=white)](https://www.youtube.com/watch?v=ID_VIDEO_VALIDACION)

</div>

### Carta de agradecimiento

Carta firmada por el cliente donde confirma que recibió y usó la aplicación.

<div align="center">

<!-- PENDIENTE (carta): guardar el escaneo como docs/carta_agradecimiento.pdf y una imagen como docs/img/carta_vista_previa.png -->
<a href="docs/carta_agradecimiento.pdf"><img src="docs/img/carta_vista_previa.png" width="300" alt="Carta de agradecimiento"/></a>

[![Ver carta](https://img.shields.io/badge/Carta-PDF-E53935?style=for-the-badge&logo=adobeacrobatreader&logoColor=white)](docs/carta_agradecimiento.pdf)

</div>

### Encuesta de satisfacción

Encuesta de usabilidad aplicada a usuarios de la app. El enlace de resultados muestra el resumen de respuestas y las gráficas de análisis. El profesor tiene acceso de editor con su cuenta institucional para consultar todas las respuestas.

<div align="center">

[![Responder la encuesta](https://img.shields.io/badge/Responder-encuesta-6E40C9?style=for-the-badge&logo=googleforms&logoColor=white)](https://docs.google.com/forms/d/e/1FAIpQLScPAy57eVhZYtUn7WI0fzV48Vqq43Uw4g1pfQoTxPaA8a6ncQ/viewform)
[![Ver resultados](https://img.shields.io/badge/Ver-resultados%20y%20an%C3%A1lisis-6E40C9?style=for-the-badge&logo=googleforms&logoColor=white)](https://docs.google.com/forms/d/e/1FAIpQLScPAy57eVhZYtUn7WI0fzV48Vqq43Uw4g1pfQoTxPaA8a6ncQ/viewanalytics)

</div>

---

## Requisitos

**Para usar la app**

| Requisito | Detalle |
| --- | --- |
| Sistema | Android 7.0 (API 24) o superior |
| Internet | Para descargar rutas y recibir avisos. Después funciona con los datos guardados. |
| Permisos | Ubicación (opcional, para rutas cercanas y alarma de bajada) y notificaciones. La lista completa y su justificación está en la [ficha de distribución](docs/DISTRIBUCION.md#4-permisos-declarados-y-su-justificación). |

**Para compilar el proyecto**

| Herramienta | Versión |
| --- | --- |
| Flutter | 3.x (Dart 3) |
| JDK | 17 o superior |
| Android SDK | API 36 |
| Supabase CLI | Para aplicar las migraciones |
| Cuentas | Supabase (plan gratuito) y Firebase (para notificaciones) |

---

## Ejecutar el proyecto desde el código

**1. Clonar e instalar dependencias**

```bash
git clone https://github.com/OmarMendez69/app_buses.git
cd app_buses
flutter pub get
```

**2. Configurar Supabase**

Crea `config.json` en la raíz a partir de `config.example.json`:

```json
{
  "SUPABASE_URL": "https://xxxx.supabase.co",
  "SUPABASE_ANON_KEY": "sb_publishable_..."
}
```

Aplica el esquema de la base de datos:

```bash
supabase link --project-ref xxxx
supabase db push
```

**3. Ejecutar**

```bash
flutter run --dart-define-from-file=config.json
```

**4. Compilar el APK de release**

```bash
flutter build apk --release --split-per-abi --dart-define-from-file=config.json
```

Para firmarlo se necesita `android/key.properties` con los datos del keystore. Ese archivo y el keystore no están en el repositorio.

---

## Arquitectura

### Video de explicación del código

<div align="center">

<a href="https://www.youtube.com/watch?v=mJoAcglz0Q4"><img src="https://img.youtube.com/vi/mJoAcglz0Q4/hqdefault.jpg" width="560" alt="Video de explicación del código"/></a>

[![Ver en YouTube](https://img.shields.io/badge/Ver%20en-YouTube-FF0000?style=for-the-badge&logo=youtube&logoColor=white)](https://www.youtube.com/watch?v=mJoAcglz0Q4)

</div>

```mermaid
flowchart LR
    subgraph App["App Flutter"]
        UI["Presentación<br/>pantallas y ViewModels"] --> DOM["Dominio<br/>catálogo, planificador, hora pico"]
        UI --> DATA["Datos<br/>repositorios y caché local"]
    end
    subgraph Supabase
        DB[("PostgreSQL<br/>tablas, RLS, triggers")]
        AUTH["Auth"]
        EF["Edge Functions"]
    end
    DATA <--> DB
    DATA <--> AUTH
    DB -- "aviso nuevo" --> EF
    EF --> FCM["Firebase<br/>Cloud Messaging"]
    FCM -- notificación --> App
```

- Patrón **MVVM** con `ChangeNotifier`, separado en capas `data`, `domain` y `presentation`.
- **Supabase:** base de datos PostgreSQL con seguridad por fila (RLS), autenticación y almacenamiento.
- **El planificador corre en el teléfono**, así que funciona sin conexión.
- **Mapas:** OpenStreetMap. **Rutas a pie:** OpenRouteService. **Búsqueda de direcciones:** Nominatim.

---

## Estructura del repositorio

```
lib/
  core/           configuración, tema, idioma, geometría, validaciones
  domain/         entidades, catálogo, planificador, hora pico
  data/           repositorios de Supabase y caché local
  servicios/      notificaciones, seguimiento del viaje, widget
  presentation/   pantallas, ViewModels y componentes
supabase/         migraciones de la base de datos y funciones
docs/             modelo de datos, distribución, privacidad, capturas y evidencias
assets/icono/     ícono de la app
android/          proyecto Android
web/              versión web
```

### Documentación

| Documento | Contenido |
| --- | --- |
| [Modelo de datos](docs/MODELO_DE_DATOS.md) | Diagrama entidad-relación y su relación con el modelo de dominio original. |
| [Ficha de distribución](docs/DISTRIBUCION.md) | Canales, ficha técnica, firma digital y permisos. |
| [Aviso de privacidad](docs/PRIVACIDAD.md) | Qué datos usa la app y cómo eliminarlos. |

---

<div align="center">

**Camiones Dolores** · Proyecto escolar · Dolores Hidalgo, Gto. · 2026

<sub>Mapa © colaboradores de OpenStreetMap</sub>

</div>
