# 🎮 ECO NEGRO - Instrucciones Rápidas

## ⚡ Inicio Rápido

### 1. Instalar Dependencias
```bash
cd eco_negro_escape
flutter pub get
```

### 2. Ejecutar el Juego
```bash
flutter run
```

### 3. Para Dispositivo Android
```bash
flutter run -d android
```

### 4. Para Dispositivo iOS
```bash
flutter run -d ios
```

### 5. Compilar APK (Android)
```bash
flutter build apk --release
```
El APK estará en: `build/app/outputs/flutter-apk/app-release.apk`

## 🎯 Controles del Juego

### En Pantalla (Táctil)
- **Esquina Inferior Izquierda**: Botones de movimiento (← →)
- **Esquina Inferior Derecha**: Botón de salto (↑)

### Orientación
- El juego se ejecuta automáticamente en **modo horizontal (landscape)**
- Los controles están optimizados para esta orientación

## 📱 Requisitos del Dispositivo

- **Android**: 5.0 (API 21) o superior
- **iOS**: 11.0 o superior
- **Orientación**: Horizontal (landscape)
- **Pantalla**: Recomendado 5" o más

## 🎨 Características Técnicas

### Físicas del Juego
- **Gravedad**: 0.5 por frame
- **Velocidad del Jugador**: 4.0 píxeles/frame
- **Fuerza de Salto**: 10.0
- **Tamaño de Tile**: 24 píxeles
- **Grid**: 32x18 tiles

### Rendimiento
- **FPS Target**: 60 FPS
- **Motor**: Custom (sin Flame)
- **Renderizado**: CustomPainter
- **Game Loop**: Ticker nativo de Flutter

## 🏆 Niveles

| Nivel | Nombre | Dificultad | Mecánica Principal |
|-------|--------|------------|-------------------|
| 1 | The Basics | ⭐ | Plataformas colapsables |
| 2 | Spikes and Deception | ⭐⭐ | Plataformas falsas |
| 3 | Falling Ceiling | ⭐⭐ | Techo que cae |
| 4 | Inverted Mind | ⭐⭐⭐ | Controles invertidos |
| 5 | The Echo's Reach | ⭐⭐⭐ | Pinchos de proximidad |
| 6 | Vertigo | ⭐⭐⭐⭐ | Gravedad invertida |
| 7 | The Obvious Trap | ⭐⭐⭐⭐ | Engaños múltiples |
| 8 | Pressure | ⭐⭐⭐⭐ | Velocidad y precisión |
| 9 | Ascent into Madness | ⭐⭐⭐⭐⭐ | Plataformas invisibles |
| 10 | The Final Echo | ⭐⭐⭐⭐⭐ | Todas las mecánicas |

## 🐛 Solución de Problemas Comunes

### El juego no compila
```bash
flutter clean
flutter pub get
flutter run
```

### Errores de dependencias
```bash
flutter doctor
flutter upgrade
```

### El juego va lento
- Ejecuta en modo release: `flutter run --release`
- Cierra otras aplicaciones
- Verifica que tu dispositivo cumpla los requisitos mínimos

### Los controles no responden
- Asegúrate de estar en modo horizontal
- Prueba en un dispositivo físico (los emuladores pueden tener problemas táctiles)
- Verifica que los botones sean visibles en pantalla

### La pantalla se ve cortada
- El juego escala automáticamente
- Verifica que la orientación esté en landscape
- Reinicia la aplicación

## 📊 Estructura de Archivos

```
eco_negro_escape/
├── lib/
│   ├── main.dart              # Entrada principal
│   ├── constants.dart         # Constantes del juego
│   ├── models/               # Modelos de datos
│   │   ├── player.dart
│   │   ├── trap.dart
│   │   ├── tile.dart
│   │   └── level_data.dart
│   ├── game/                 # Lógica del juego
│   │   └── game_engine.dart
│   ├── screens/              # Pantallas
│   │   ├── menu_screen.dart
│   │   └── game_screen.dart
│   └── widgets/              # Widgets personalizados
│       ├── game_painter.dart
│       └── game_controls.dart
├── test/                     # Tests
├── android/                  # Configuración Android
├── ios/                      # Configuración iOS
└── pubspec.yaml             # Dependencias
```

## 🎮 Tips de Juego

1. **Nivel 1-3**: Aprende las mecánicas básicas
2. **Nivel 4-6**: Prepárate para lo inesperado
3. **Nivel 7-9**: Cuestiona todo lo que ves
4. **Nivel 10**: Combina todo lo aprendido

### Consejos Específicos

- **Plataformas Invisibles**: Salta con fe, están ahí
- **Controles Invertidos**: Piensa al revés
- **Gravedad Invertida**: El techo es el nuevo suelo
- **Puertas Falsas**: Si parece demasiado fácil, probablemente lo sea
- **Techos que Caen**: Corre y no mires atrás

## 🔧 Comandos Útiles

```bash
# Ver dispositivos conectados
flutter devices

# Ejecutar en dispositivo específico
flutter run -d <device-id>

# Compilar para producción
flutter build apk --release        # Android
flutter build ios --release        # iOS

# Limpiar proyecto
flutter clean

# Actualizar Flutter
flutter upgrade

# Ver información del sistema
flutter doctor -v

# Ejecutar tests
flutter test

# Analizar código
flutter analyze
```

## 📝 Notas Importantes

- **Orientación Forzada**: El juego solo funciona en horizontal
- **Sin Dependencias Externas**: No usa Flame ni otros motores
- **Físicas Deterministas**: Cada nivel se comporta igual siempre
- **Optimizado para Móvil**: Controles táctiles nativos

## 🚀 Próximos Pasos

1. Ejecuta el juego
2. Completa el tutorial (Nivel 1)
3. Desafíate con los niveles avanzados
4. ¡Escapa del Eco Negro!

---

**¿Listo para escapar? ¡Buena suerte, Sujeto 7!** 🎮
