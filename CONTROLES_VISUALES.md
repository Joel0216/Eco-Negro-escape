# 🎮 ECO NEGRO - Guía Visual de Controles

## 📱 Disposición de Controles en Pantalla

```
┌─────────────────────────────────────────────────────────────┐
│  NIVEL 1                                    SUJETO 7        │
│                                                              │
│                                                              │
│                    [ÁREA DE JUEGO]                          │
│                                                              │
│                                                              │
│                                                              │
│                                                              │
│  ┌───┐ ┌───┐                                      ┌───┐    │
│  │ ← │ │ → │                                      │ ↑ │    │
│  └───┘ └───┘                                      └───┘    │
└─────────────────────────────────────────────────────────────┘
   MOVER                                            SALTAR
```

## 🕹️ Controles Detallados

### Botones de Movimiento (Esquina Inferior Izquierda)

#### Botón Izquierda (←)
```
┌─────────┐
│    ←    │  • Tamaño: 70x70 píxeles
│         │  • Color: Cyan con fondo semi-transparente
└─────────┘  • Acción: Mover al jugador hacia la izquierda
             • Velocidad: 4.0 píxeles/frame
```

#### Botón Derecha (→)
```
┌─────────┐
│    →    │  • Tamaño: 70x70 píxeles
│         │  • Color: Cyan con fondo semi-transparente
└─────────┘  • Acción: Mover al jugador hacia la derecha
             • Velocidad: 4.0 píxeles/frame
```

### Botón de Salto (Esquina Inferior Derecha)

#### Botón Saltar (↑)
```
┌───────────┐
│     ↑     │  • Tamaño: 80x80 píxeles (más grande)
│           │  • Color: Cyan con fondo semi-transparente
└───────────┘  • Acción: Saltar (solo si está en el suelo)
               • Fuerza: 10.0 unidades
```

## 🎯 Cómo Usar los Controles

### Movimiento Básico

1. **Caminar a la Izquierda**
   ```
   Mantén presionado el botón ←
   El jugador se moverá continuamente hacia la izquierda
   ```

2. **Caminar a la Derecha**
   ```
   Mantén presionado el botón →
   El jugador se moverá continuamente hacia la derecha
   ```

3. **Detenerse**
   ```
   Suelta el botón de dirección
   El jugador se detendrá inmediatamente
   ```

### Salto

1. **Salto Normal**
   ```
   Toca el botón ↑ mientras estás en el suelo
   El jugador saltará hacia arriba
   ```

2. **Salto en Movimiento**
   ```
   Mantén presionado ← o → y toca ↑
   El jugador saltará mientras se mueve
   ```

3. **No Puedes Saltar en el Aire**
   ```
   Solo puedes saltar cuando estás tocando el suelo
   Espera a aterrizar para volver a saltar
   ```

## 🎨 Feedback Visual de los Controles

### Estados de los Botones

#### Estado Normal
```
┌─────────┐
│    →    │  • Fondo: Blanco semi-transparente (20%)
│         │  • Borde: Cyan (2px)
└─────────┘  • Icono: Cyan
```

#### Estado Presionado
```
┌─────────┐
│    →    │  • Mismo aspecto visual
│  [···]  │  • Acción: Se ejecuta mientras está presionado
└─────────┘  • Feedback: Movimiento del jugador
```

## 🔄 Mecánicas Especiales de Control

### Controles Invertidos (Nivel 4, 10)
```
Cuando activas la trampa INVERT_CONTROLS:

Normal:          Invertido:
← = Izquierda    ← = Derecha
→ = Derecha      → = Izquierda

Mensaje: "Your mind twists..."
```

### Gravedad Invertida (Nivel 6, 10)
```
Cuando activas la trampa INVERT_GRAVITY:

Normal:          Invertido:
↑ = Saltar       ↑ = "Saltar" hacia abajo
Caes hacia       Caes hacia
abajo            arriba

Mensaje: "The world turns."
```

### Velocidad Modificada (Nivel 6)
```
Cuando activas la trampa SPEED_CHANGE:

Normal:          Lento (0.5x):
Velocidad 4.0    Velocidad 2.0

Rápido (2.0x):
Velocidad 8.0
```

## 📐 Posicionamiento Exacto

### Coordenadas de los Controles

```dart
// Botones de Movimiento (Izquierda)
Positioned(
  left: 20,      // 20 píxeles desde el borde izquierdo
  bottom: 20,    // 20 píxeles desde el borde inferior
  child: Row(
    children: [
      LeftButton,   // 70x70
      SizedBox(width: 10),  // Espacio de 10px
      RightButton,  // 70x70
    ],
  ),
)

// Botón de Salto (Derecha)
Positioned(
  right: 20,     // 20 píxeles desde el borde derecho
  bottom: 20,    // 20 píxeles desde el borde inferior
  child: JumpButton,  // 80x80
)
```

## 🎮 Tips de Control

### Para Principiantes

1. **Practica el Movimiento Básico**
   - Nivel 1 es perfecto para familiarizarte
   - Prueba caminar de izquierda a derecha
   - Practica saltos cortos y largos

2. **Timing del Salto**
   - Salta justo antes del borde de una plataforma
   - No saltes demasiado pronto o tarde
   - Mantén el botón de dirección mientras saltas

3. **Control de Velocidad**
   - Suelta el botón para detenerte rápido
   - Usa toques cortos para movimientos precisos
   - Mantén presionado para velocidad máxima

### Para Jugadores Avanzados

1. **Saltos de Precisión**
   - Combina movimiento y salto para distancias exactas
   - Usa la física del juego a tu favor
   - Calcula la trayectoria antes de saltar

2. **Controles Invertidos**
   - Piensa al revés antes de presionar
   - Practica en áreas seguras primero
   - Mantén la calma y concéntrate

3. **Gravedad Invertida**
   - El techo se convierte en el suelo
   - Los saltos te llevan hacia abajo
   - Reorienta tu perspectiva mental

## 🚫 Errores Comunes

### ❌ Saltar en el Aire
```
Problema: Presionar ↑ mientras estás cayendo
Solución: Espera a tocar el suelo antes de saltar
```

### ❌ Movimiento Errático
```
Problema: Presionar ambos botones de dirección
Solución: Presiona solo un botón a la vez
```

### ❌ No Detenerse a Tiempo
```
Problema: Mantener presionado el botón demasiado tiempo
Solución: Suelta el botón antes de llegar al borde
```

### ❌ Confusión con Controles Invertidos
```
Problema: Olvidar que los controles están invertidos
Solución: Lee el mensaje "Your mind twists..." y adapta
```

## 📱 Optimización para Diferentes Dispositivos

### Smartphones Pequeños (< 5")
- Los botones pueden parecer grandes
- Usa toques precisos
- Considera la posición de tus pulgares

### Smartphones Medianos (5-6")
- Tamaño ideal para los controles
- Posición cómoda para los pulgares
- Experiencia óptima

### Tablets (> 7")
- Los botones pueden parecer pequeños
- Más espacio visual para el juego
- Considera usar ambas manos

## 🎯 Ejercicios de Práctica

### Ejercicio 1: Movimiento Básico
```
1. Camina de izquierda a derecha
2. Detente en el centro
3. Regresa al inicio
4. Repite 5 veces
```

### Ejercicio 2: Saltos Simples
```
1. Salta en el mismo lugar 5 veces
2. Camina y salta sin detenerte
3. Practica saltos de diferentes longitudes
```

### Ejercicio 3: Precisión
```
1. Salta sobre una plataforma pequeña
2. Aterriza exactamente en el centro
3. Repite hasta dominarlo
```

### Ejercicio 4: Controles Invertidos
```
1. Activa la trampa de inversión
2. Practica movimiento básico
3. Intenta completar un recorrido simple
```

## 🏆 Dominio de Controles

### Nivel Principiante ⭐
- Puedes moverte y saltar
- Completas el Nivel 1-3
- Entiendes los controles básicos

### Nivel Intermedio ⭐⭐⭐
- Dominas saltos de precisión
- Te adaptas a controles invertidos
- Completas el Nivel 4-7

### Nivel Avanzado ⭐⭐⭐⭐⭐
- Controlas gravedad invertida
- Completas niveles sin morir
- Dominas el Nivel 8-10

---

**¡Practica estos controles y conviértete en un maestro del Eco Negro!** 🎮
