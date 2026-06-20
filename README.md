# DOOM 2D — Proyecto Flutter

Juego top-down de disparos hecho en Flutter puro (sin paquetes externos),
con renderizado mediante `CustomPaint`, motor de juego propio, mapas,
enemigos, armas y controles táctiles.

## Estructura del proyecto

```
doom2d_flutter/
├── android/              # Proyecto nativo Android (generado para ti)
├── ios/                  # Carpeta reservada para iOS (vacía, ver nota abajo)
├── lib/
│   ├── main.dart          # Punto de entrada
│   ├── game/               # Lógica del juego (motor, enemigos, armas, mapa...)
│   ├── rendering/           # Pintado en pantalla (CustomPainter)
│   ├── ui/                  # Menús, HUD, controles táctiles
│   └── utils/                # Constantes y manejador de audio
├── assets/                # Carpetas vacías listas para imágenes/audio
├── test/                  # Test básico de arranque
└── pubspec.yaml           # Dependencias del proyecto
```

## Requisitos previos

1. **Flutter SDK** instalado (recomendado: la versión estable más reciente).
   Descárgalo desde: https://docs.flutter.dev/get-started/install
2. **Android Studio** con el plugin de Flutter y Dart instalado
   (Android Studio → Settings/Preferences → Plugins → buscar "Flutter").
3. Un emulador Android configurado, o un dispositivo físico con
   depuración USB habilitada.

## Cómo abrirlo en Android Studio

1. Abre Android Studio.
2. **File → Open...** y selecciona la carpeta `doom2d_flutter` (la carpeta
   raíz que contiene `pubspec.yaml`, no la carpeta `lib` sola).
3. Espera a que Android Studio indexe el proyecto y descargue las
   dependencias (verás una barra de progreso abajo).
4. Si te pide crear `android/local.properties`, dejalo: Android Studio lo
   genera automáticamente con la ruta de tu SDK de Android y de Flutter.
5. Selecciona un emulador o dispositivo en el selector de la barra
   superior.
6. Presiona el botón ▶ **Run** (o `Shift+F10`).

## Cómo correrlo por línea de comandos (alternativa)

Desde la carpeta `doom2d_flutter`:

```bash
flutter pub get
flutter devices        # confirma que tu emulador/dispositivo aparece
flutter run
```

## Notas importantes

- **El juego está forzado a modo horizontal (landscape)** y pantalla
  completa inmersiva — esto ya viene configurado tanto en `main.dart`
  como en el `AndroidManifest.xml`.
- **No se usan paquetes externos**: revisé todo el código y solo depende
  del SDK de Flutter (`material`, `services`, `scheduler`, `dart:math`,
  `dart:ui`). Por eso el `pubspec.yaml` es mínimo.
- **Audio**: `lib/utils/audio_manager.dart` está armado como un
  placeholder (no reproduce sonido real todavía). Internamente ya dice
  que está listo para integrarse con paquetes como `audioplayers` o
  `flame_audio` — avísame si quieres que lo conecte a sonidos reales.
- **Ícono de la app**: generé un ícono temporal simple en
  `android/app/src/main/res/mipmap-*/ic_launcher.png`. Si tienes un
  logo propio, puedo reemplazarlo por ti.
- **iOS**: dejé la carpeta `ios/` vacía a propósito. Si también necesitas
  correrlo en iOS/Xcode, dímelo y te genero esa estructura también (no
  estaba en tu pedido original, que mencionaba solo Android Studio).

## Si algo falla al abrir

- "**SDK location not found**": Android Studio no detectó la ruta de
  Flutter o de Android. Ve a **File → Settings → Languages & Frameworks
  → Flutter** y verifica que la ruta del SDK de Flutter esté bien puesta.
- "**Gradle sync failed**": revisa tu conexión a internet (Gradle
  descarga dependencias la primera vez) y que tengas JDK 17 configurado
  en Android Studio.
