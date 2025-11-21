# 🎮 ECO NEGRO - Documentación Técnica de Mecánicas

## 📐 Sistema de Coordenadas

### Grid System
- **Ancho**: 32 tiles
- **Alto**: 18 tiles
- **Tamaño de Tile**: 24 píxeles
- **Resolución Base**: 768x432 píxeles

### Conversión de Coordenadas
```dart
double gridX(int x) => x * 24.0;  // Tile X a píxeles
double gridY(int y) => y * 24.0;  // Tile Y a píxeles
```

## ⚙️ Constantes Físicas

### Movimiento del Jugador
```dart
PLAYER_SPEED = 4.0      // Píxeles por frame
JUMP_FORCE = 10.0       // Velocidad inicial del salto
GRAVITY = 0.5           // Aceleración por frame
```

### Dimensiones del Jugador
```dart
PLAYER_WIDTH = 19.2     // 80% del tile (24 * 0.8)
PLAYER_HEIGHT = 19.2    // 80% del tile (24 * 0.8)
```

### Otras Constantes
```dart
PROXIMITY_DISTANCE = 100.0    // Distancia de activación
CEILING_FALL_SPEED = 5.0      // Velocidad de caída del techo
COLLAPSE_DELAY = 0.5          // Segundos antes de colapsar
```

## 🎯 Sistema de Colisiones

### AABB (Axis-Aligned Bounding Box)
```dart
bool checkCollision(x1, y1, w1, h1, x2, y2, w2, h2) {
  return x1 < x2 + w2 &&
         x1 + w1 > x2 &&
         y1 < y2 + h2 &&
         y1 + h1 > y2;
}
```

### Resolución de Colisiones
1. Detectar colisión
2. Calcular overlap en cada dirección
3. Resolver por el lado con menor overlap
4. Ajustar posición y velocidad

## 🧱 Tipos de Tiles

### 1. PLATFORM (Plataforma Normal)
- **Sólido**: ✅
- **Visible**: ✅
- **Color**: Gris oscuro (#404040)
- **Comportamiento**: Bloque estático normal

### 2. FAKE_PLATFORM (Plataforma Falsa)
- **Sólido**: ❌
- **Visible**: ✅
- **Color**: Gris oscuro semi-transparente (#80404040)
- **Comportamiento**: Parece sólida pero el jugador la atraviesa

### 3. INVISIBLE_PLATFORM (Plataforma Invisible)
- **Sólido**: ✅
- **Visible**: ❌
- **Color**: Transparente
- **Comportamiento**: Sólida pero invisible, el jugador camina sobre el aire

## 🔥 Tipos de Trampas

### 1. SPIKE (Pincho)
- **Letal**: ✅
- **Visible**: Siempre
- **Color**: Rojo
- **Forma**: Triángulo
- **Comportamiento**: Mata al contacto instantáneamente

### 2. PROXIMITY_SPIKE (Pincho de Proximidad)
- **Letal**: ✅ (cuando está activo)
- **Visible**: Solo cuando se activa
- **Color**: Rojo
- **Trigger**: Distancia < 100 píxeles
- **Comportamiento**: 
  ```dart
  distance = sqrt((playerX - spikeX)² + (playerY - spikeY)²)
  if (distance < PROXIMITY_DISTANCE) {
    isTriggered = true
  }
  ```

### 3. DOOR (Puerta Real)
- **Letal**: ❌
- **Visible**: ✅
- **Color**: Cyan
- **Comportamiento**: Meta del nivel, avanza al siguiente

### 4. FAKE_DOOR (Puerta Falsa)
- **Letal**: ✅
- **Visible**: ✅
- **Color**: Púrpura
- **Mensaje**: "The exit lied."
- **Comportamiento**: Parece una salida pero mata al jugador

### 5. FALLING_CEILING (Techo que Cae)
- **Letal**: ✅ (al impactar)
- **Visible**: ✅
- **Color**: Gris oscuro (#303030)
- **Trigger**: Jugador pasa por debajo (misma coordenada X)
- **Comportamiento**:
  ```dart
  if (playerX + playerWidth > ceilingX && 
      playerX < ceilingX + ceilingWidth &&
      playerY > ceilingY) {
    isTriggered = true
    ceilingY += CEILING_FALL_SPEED  // Cada frame
  }
  ```

### 6. COLLAPSING_PLATFORM (Plataforma Colapsable)
- **Letal**: ❌ (pero te hace caer)
- **Visible**: ✅ (se desvanece)
- **Comportamiento**:
  ```dart
  if (playerTouches) {
    isTriggered = true
    collapseTimer += deltaTime
    opacity = 1.0 - (collapseTimer / COLLAPSE_DELAY)
    if (collapseTimer > COLLAPSE_DELAY) {
      isActive = false  // Desaparece
    }
  }
  ```

### 7. INVERT_CONTROLS (Invertir Controles)
- **Letal**: ❌
- **Visible**: ❌
- **Mensaje**: "Your mind twists..."
- **Comportamiento**:
  ```dart
  if (collision && !player.controlsInverted) {
    player.controlsInverted = true
    // Izquierda se vuelve Derecha
    // Derecha se vuelve Izquierda
  }
  ```

### 8. INVERT_GRAVITY (Invertir Gravedad)
- **Letal**: ❌
- **Visible**: ❌
- **Mensaje**: "The world turns."
- **Comportamiento**:
  ```dart
  if (collision) {
    player.gravityInverted = !player.gravityInverted
    // Gravedad positiva se vuelve negativa (caes hacia arriba)
    // Gravedad negativa se vuelve positiva (caes hacia abajo)
  }
  ```

### 9. SPEED_CHANGE (Cambio de Velocidad)
- **Letal**: ❌
- **Visible**: ❌
- **Comportamiento**:
  ```dart
  if (collision) {
    player.speedMultiplier = trap.speedMultiplier
    // Ejemplo: 0.5 = mitad de velocidad
    // Ejemplo: 2.0 = doble velocidad
  }
  ```

## 🎮 Sistema de Movimiento

### Movimiento Horizontal
```dart
void moveLeft() {
  direction = controlsInverted ? 1 : -1
  velocityX = direction * PLAYER_SPEED * speedMultiplier
}

void moveRight() {
  direction = controlsInverted ? -1 : 1
  velocityX = direction * PLAYER_SPEED * speedMultiplier
}
```

### Salto
```dart
void jump() {
  if (isOnGround) {
    velocityY = gravityInverted ? JUMP_FORCE : -JUMP_FORCE
    isOnGround = false
  }
}
```

### Gravedad
```dart
void applyGravity() {
  if (!isOnGround) {
    velocityY += gravityInverted ? -GRAVITY : GRAVITY
  }
}
```

### Actualización de Posición
```dart
void update() {
  x += velocityX
  y += velocityY
}
```

## 💀 Condiciones de Muerte

### 1. Contacto con Pinchos
```dart
if (collision with SPIKE || collision with active PROXIMITY_SPIKE) {
  death("Impaled by darkness...")
}
```

### 2. Puerta Falsa
```dart
if (collision with FAKE_DOOR) {
  death("The exit lied.")
}
```

### 3. Techo que Cae
```dart
if (collision with FALLING_CEILING) {
  death("Crushed by the weight above...")
}
```

### 4. Caída al Vacío
```dart
if (playerY > screenHeight + 50 || playerY < -50) {
  death("Lost to the void...")
}
```

## 🏆 Condición de Victoria

### Completar Nivel
```dart
if (collision with DOOR) {
  if (currentLevel == 10) {
    gameComplete()
  } else {
    nextLevel()
  }
}
```

## 🔄 Game Loop

### Ciclo Principal (60 FPS)
```dart
void update() {
  // 1. Aplicar gravedad
  player.applyGravity()
  
  // 2. Actualizar posición del jugador
  player.update()
  
  // 3. Resolver colisiones con tiles
  handleTileCollisions()
  
  // 4. Actualizar trampas
  for (trap in traps) {
    trap.update(player.x, player.y)
  }
  
  // 5. Verificar colisiones con trampas
  handleTrapCollisions()
  
  // 6. Verificar condiciones de muerte
  checkDeathConditions()
}
```

## 🎨 Sistema de Renderizado

### Orden de Dibujado
1. Tiles (plataformas)
2. Trampas
3. Jugador
4. HUD

### Escalado Automático
```dart
scaleX = screenWidth / (GRID_WIDTH * TILE_SIZE)
scaleY = screenHeight / (GRID_HEIGHT * TILE_SIZE)
scale = min(scaleX, scaleY)
```

## 📊 Datos de Nivel

### Estructura de Nivel
```dart
class LevelData {
  int levelNumber
  String startMessage
  double startX
  double startY
  List<Tile> tiles
  List<Trap> traps
}
```

### Ejemplo de Nivel
```dart
Level 1: The Basics
- Start: (2, 14)
- Message: "The first echo... Move."
- Tiles:
  * Suelo completo en y=16
- Traps:
  * Plataformas colapsables en x=8-15, y=12
  * Puerta en (28, 15)
```

## 🔧 Optimizaciones

### Colisiones
- Solo verificar tiles cercanos al jugador
- Usar AABB para detección rápida
- Resolver colisiones en orden de prioridad

### Renderizado
- Solo dibujar elementos visibles
- Usar CustomPainter para eficiencia
- Escalar una sola vez por frame

### Memoria
- Reutilizar objetos Paint
- No crear objetos en el game loop
- Precalcular valores constantes

## 🐛 Debug Tips

### Visualizar Colisiones
```dart
// Dibujar hitboxes
Paint debugPaint = Paint()
  ..color = Colors.red
  ..style = PaintingStyle.stroke
  ..strokeWidth = 2;
canvas.drawRect(playerHitbox, debugPaint);
```

### Mostrar Plataformas Invisibles
```dart
// Temporalmente hacer visibles
if (DEBUG_MODE) {
  paint.color = Colors.blue.withOpacity(0.3);
  canvas.drawRect(invisiblePlatform, paint);
}
```

### Log de Eventos
```dart
print('Player position: ($x, $y)');
print('Velocity: ($velocityX, $velocityY)');
print('On ground: $isOnGround');
```

---

**Esta documentación técnica te ayudará a entender y modificar las mecánicas del juego.** 🎮
