<div align="center">

<img src="assets/icono/icono.png" alt="Ícono de Camiones Dolores" width="120"/>

# Camiones Dolores

**Sistema de Información de Transporte de Dolores Hidalgo, Gto.**

Qué camión te lleva, dónde tomarlo, dónde bajarte, cada cuánto pasa y si hoy hay algún cambio.

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white)
![Supabase](https://img.shields.io/badge/Supabase-PostgreSQL-3ECF8E?logo=supabase&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-Cloud%20Messaging-FFCA28?logo=firebase&logoColor=black)
![Android](https://img.shields.io/badge/Android-7.0%2B-3DDC84?logo=android&logoColor=white)

**[Descargar en itch.io](https://omar-mendez.itch.io/ruta-dh)** · **[Video de navegación](https://www.youtube.com/watch?v=P3-__Ilz4bk)** · **[Modelo de datos](docs/MODELO_DE_DATOS.md)** · **[Ficha de distribución](docs/DISTRIBUCION.md)**

</div>

---

**Aplicaciones Móviles · Grupo GTID243 · UTNG**
Jesús Omar Méndez Enríquez · Jesua Emmanuel Rico Pacheco

## Contenido

1. [Propósito](#propósito)
2. [Video de navegación](#video-de-navegación)
3. [Descarga](#descarga)
4. [Funciones](#funciones)
5. [Requisitos](#requisitos)
6. [Instalación y uso](#instalación-y-uso)
7. [Ejecutar el proyecto desde el código](#ejecutar-el-proyecto-desde-el-código)
8. [Arquitectura](#arquitectura)
9. [Estructura del repositorio](#estructura-del-repositorio)
10. [Documentación](#documentación)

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

## Video de navegación

Recorrido por la app con los tres perfiles: visitante, usuario y administrador. Clic en la imagen para verlo en YouTube.

<div align="center">

[![Video de navegación de Camiones Dolores](https://img.youtube.com/vi/P3-__Ilz4bk/hqdefault.jpg)](https://www.youtube.com/watch?v=P3-__Ilz4bk)

</div>

---

## Descarga

| Canal | Enlace |
| --- | --- |
| itch.io | [omar-mendez.itch.io/ruta-dh](https://omar-mendez.itch.io/ruta-dh) |
| GitHub Releases | [Última versión](../../releases/latest) |

El APK de release está firmado con un keystore propio. Para verificar que no fue modificado, compara su SHA-256 con el publicado en la [ficha de distribución](docs/DISTRIBUCION.md#3-firma-digital-keystore).

---

## Funciones

La app tiene tres perfiles, cada uno con su propia pantalla principal.

| Perfil | Pantalla principal | Qué puede hacer |
| --- | --- | --- |
| Visitante (sin cuenta) | Rutas disponibles | Consultar rutas, paradas, horarios y hora pico; planear viajes; seguir rutas y recibir avisos; leer el tablón. |
| Usuario | Mapa con rutas cercanas | Todo lo anterior, más reportar, publicar y comentar en el tablón, guardar viajes con recordatorio y recibir el aviso de último camión. |
| Administrador | Panel de administración | Gestionar rutas, recorridos, paradas, horarios, lugares, avisos y días especiales; revisar reportes, moderar el tablón y administrar usuarios. |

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

## Instalación y uso

1. Descarga el APK desde [itch.io](https://omar-mendez.itch.io/ruta-dh).
2. Ábrelo en el teléfono. Si Android lo pide, permite **instalar apps de orígenes desconocidos**.
3. Si aparece Play Protect, toca **Más detalles** y luego **Instalar de todos modos**: aparece porque la app no viene de Play Store.
4. Abre la app y elige:
   - **Continuar como visitante** para consultar sin cuenta.
   - **Crear cuenta** para reportar, publicar y guardar viajes.
5. Para planear un viaje, escribe tu destino en **"¿A dónde vas?"**, elige una opción y toca **Iniciar viaje** para que te avise antes de bajar.
6. Para recibir avisos de una ruta, ábrela y toca **Avisarme si esta ruta cambia**.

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
docs/             modelo de datos, distribución y privacidad
assets/icono/     ícono de la app
android/          proyecto Android
web/              versión web
```

---

## Documentación

| Documento | Contenido |
| --- | --- |
| [Modelo de datos](docs/MODELO_DE_DATOS.md) | Diagrama entidad-relación y su relación con el modelo de dominio original. |
| [Ficha de distribución](docs/DISTRIBUCION.md) | Canales, ficha técnica, firma digital y permisos. |
| [Aviso de privacidad](docs/PRIVACIDAD.md) | Qué datos usa la app y cómo eliminarlos. |

---

<div align="center">
<sub>Mapa © colaboradores de OpenStreetMap · Proyecto escolar, Dolores Hidalgo, Gto.</sub>
</div>
