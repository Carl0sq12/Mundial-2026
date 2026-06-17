# Mundial 2026 App

Aplicación Flutter para consultar los partidos del Mundial 2026 por fecha y
ver el detalle de cada encuentro, incluyendo marcador, estadio, fase, grupo y
hora local.

## Tecnologías

- Flutter y Dart
- Dio para consumo HTTP
- `intl` para fechas
- apifootball.com API V3
- `flutter_launcher_icons` para generar el icono Android

## Arquitectura

El proyecto sigue Clean Architecture por funcionalidad:

- `domain`: entidades, contratos de repositorio y casos de uso.
- `data`: modelos, datasource remoto e implementación del repositorio.
- `presentation`: páginas y widgets.
- `core`: configuración de red, constantes, errores y utilidades compartidas.

## Historias de usuario

- Consultar los partidos del Mundial para una fecha dentro del torneo.
- Ver un estado descriptivo cuando no hay partidos o la API falla.
- Abrir el detalle de un partido sin perder la fecha seleccionada en el inicio.
- Consultar equipos, marcador, estadio, grupo, fase y fecha/hora local.

## Instalación

1. Instala Flutter y verifica el entorno con `flutter doctor`.
2. Ejecuta `flutter pub get`.
3. Genera los iconos con `dart run flutter_launcher_icons`.
4. Inicia la app pasando una API key de apifootball:

```bash
flutter run --dart-define=FOOTBALL_API_KEY=TU_API_KEY_DE_APIFOOTBALL
```

La clave se obtiene en tu cuenta de [apifootball](https://apifootball.com/).
La app usa `https://apiv3.apifootball.com/` y envía la clave como parámetro
`APIkey`, como indica la [documentación V3](https://apifootball.com/documentation/).

Si conoces el `league_id` exacto del Mundial 2026 en tu plan, puedes pasarlo
para que la API filtre desde el servidor:

```bash
flutter run --dart-define=FOOTBALL_API_KEY=TU_API_KEY_DE_APIFOOTBALL --dart-define=FOOTBALL_LEAGUE_ID=ID_DEL_MUNDIAL
```

Si `FOOTBALL_API_KEY` no fue configurada, la aplicación usa datos simulados
locales para que el flujo pueda demostrarse sin conexión a la API.

## Calidad

```bash
flutter analyze
flutter test
```

Las pruebas cubren parsing de JSON, datos opcionales, listas con y sin
partidos, errores HTTP, navegación al detalle y límites del selector de fecha.

## Capturas de pantalla

Agrega las capturas finales en `docs/screenshots/` y enlázalas aquí antes de
publicar el repositorio.

## APK y releases

Publica el APK firmado en la sección **Releases** del repositorio GitHub y
reemplaza esta sección con el enlace de descarga.
