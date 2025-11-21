import '../constants.dart';
import 'tile.dart';
import 'trap.dart';

class LevelData {
  final int levelNumber;
  final String startMessage;
  final double startX;
  final double startY;
  final List<Tile> tiles;
  final List<Trap> traps;

  LevelData({
    required this.levelNumber,
    required this.startMessage,
    required this.startX,
    required this.startY,
    required this.tiles,
    required this.traps,
  });

  static List<LevelData> getAllLevels() {
    return [
      _level1(),
      _level2(),
      _level3(),
      _level4(),
      _level5(),
      _level6(),
      _level7(),
      _level8(),
      _level9(),
      _level10(),
    ];
  }

  static double _gridX(int x) => x * GameConstants.tileSize;
  static double _gridY(int y) => y * GameConstants.tileSize - 80; // Subir todo 80px para evitar que el HUD tape

  static LevelData _level1() {
    List<Tile> tiles = [];
    List<Trap> traps = [];

    // Suelo completo
    for (int i = 0; i < GameConstants.gridWidth; i++) {
      tiles.add(Tile(x: _gridX(i), y: _gridY(16), type: TileType.platform));
    }

    // Plataformas colapsables (puente)
    for (int i = 8; i <= 15; i++) {
      traps.add(Trap(
        x: _gridX(i),
        y: _gridY(12),
        type: TrapType.collapsingPlatform,
      ));
    }

    // Puerta
    traps.add(Trap(x: _gridX(28), y: _gridY(15), type: TrapType.door));

    return LevelData(
      levelNumber: 1,
      startMessage: "The first echo... Move.",
      startX: _gridX(2),
      startY: _gridY(14),
      tiles: tiles,
      traps: traps,
    );
  }

  static LevelData _level2() {
    List<Tile> tiles = [];
    List<Trap> traps = [];

    // Suelo
    for (int i = 0; i < GameConstants.gridWidth; i++) {
      tiles.add(Tile(x: _gridX(i), y: _gridY(16), type: TileType.platform));
    }

    // Plataforma falsa
    tiles.add(Tile(x: _gridX(19), y: _gridY(14), type: TileType.fakePlatform));

    // Pinchos
    for (int i in [8, 9, 10, 14, 15]) {
      traps.add(Trap(x: _gridX(i), y: _gridY(15), type: TrapType.spike));
    }

    // Puerta
    traps.add(Trap(x: _gridX(28), y: _gridY(15), type: TrapType.door));

    return LevelData(
      levelNumber: 2,
      startMessage: "The floor seems... hungry.",
      startX: _gridX(2),
      startY: _gridY(14),
      tiles: tiles,
      traps: traps,
    );
  }

  static LevelData _level3() {
    List<Tile> tiles = [];
    List<Trap> traps = [];

    // Suelo
    for (int i = 0; i < GameConstants.gridWidth; i++) {
      tiles.add(Tile(x: _gridX(i), y: _gridY(16), type: TileType.platform));
    }

    // Techo que cae
    traps.add(Trap(
      x: _gridX(10),
      y: _gridY(0),
      width: GameConstants.tileSize * 8,
      height: GameConstants.tileSize * 4,
      type: TrapType.fallingCeiling,
    ));

    // Puerta
    traps.add(Trap(x: _gridX(28), y: _gridY(15), type: TrapType.door));

    return LevelData(
      levelNumber: 3,
      startMessage: "The silence above is heavy.",
      startX: _gridX(2),
      startY: _gridY(14),
      tiles: tiles,
      traps: traps,
    );
  }

  static LevelData _level4() {
    List<Tile> tiles = [];
    List<Trap> traps = [];

    // Suelo principal
    for (int i = 0; i < GameConstants.gridWidth; i++) {
      tiles.add(Tile(x: _gridX(i), y: _gridY(16), type: TileType.platform));
    }

    // Plataforma elevada (inicio)
    for (int i = 0; i <= 6; i++) {
      tiles.add(Tile(x: _gridX(i), y: _gridY(12), type: TileType.platform));
    }

    // Plataformas intermedias (escalones)
    for (int i = 10; i <= 14; i++) {
      tiles.add(Tile(x: _gridX(i), y: _gridY(14), type: TileType.platform));
    }

    for (int i = 18; i <= 22; i++) {
      tiles.add(Tile(x: _gridX(i), y: _gridY(13), type: TileType.platform));
    }

    // Invertir controles (en la plataforma inicial)
    traps.add(Trap(
      x: _gridX(4),
      y: _gridY(11),
      type: TrapType.invertControls,
    ));

    // Pinchos estratégicos en el suelo
    for (int i in [8, 9, 16, 17, 24, 25, 26]) {
      traps.add(Trap(x: _gridX(i), y: _gridY(15), type: TrapType.spike));
    }

    // Puerta
    traps.add(Trap(x: _gridX(28), y: _gridY(15), type: TrapType.door));

    return LevelData(
      levelNumber: 4,
      startMessage: "Left is right... up is down?",
      startX: _gridX(2),
      startY: _gridY(10),
      tiles: tiles,
      traps: traps,
    );
  }

  static LevelData _level5() {
    List<Tile> tiles = [];
    List<Trap> traps = [];

    // Suelo
    for (int i = 0; i < GameConstants.gridWidth; i++) {
      tiles.add(Tile(x: _gridX(i), y: _gridY(16), type: TileType.platform));
    }

    // Escalera de plataformas
    for (int i = 8; i <= 12; i++) {
      tiles.add(Tile(x: _gridX(i), y: _gridY(14), type: TileType.platform));
    }
    for (int i = 16; i <= 20; i++) {
      tiles.add(Tile(x: _gridX(i), y: _gridY(12), type: TileType.platform));
    }

    // Plataforma colapsable
    traps.add(Trap(x: _gridX(20), y: _gridY(11), type: TrapType.collapsingPlatform));

    // Pinchos de proximidad
    for (int i in [22, 23, 24]) {
      traps.add(Trap(x: _gridX(i), y: _gridY(15), type: TrapType.proximitySpike));
    }

    // Puerta
    traps.add(Trap(x: _gridX(28), y: _gridY(15), type: TrapType.door));

    return LevelData(
      levelNumber: 5,
      startMessage: "The very ground recoils...",
      startX: _gridX(2),
      startY: _gridY(14),
      tiles: tiles,
      traps: traps,
    );
  }

  static LevelData _level6() {
    List<Tile> tiles = [];
    List<Trap> traps = [];

    // Suelo
    for (int i = 0; i < GameConstants.gridWidth; i++) {
      tiles.add(Tile(x: _gridX(i), y: _gridY(16), type: TileType.platform));
    }

    // Techo
    for (int i = 0; i < GameConstants.gridWidth; i++) {
      tiles.add(Tile(x: _gridX(i), y: _gridY(0), type: TileType.platform));
    }

    // Invertir gravedad (inicio)
    traps.add(Trap(x: _gridX(6), y: _gridY(15), type: TrapType.invertGravity));

    // Cambio de velocidad
    traps.add(Trap(
      x: _gridX(15),
      y: _gridY(5),
      type: TrapType.speedChange,
      speedMultiplier: 0.5,
    ));
    traps.add(Trap(
      x: _gridX(16),
      y: _gridY(5),
      type: TrapType.speedChange,
      speedMultiplier: 0.5,
    ));

    // Invertir gravedad (retorno)
    traps.add(Trap(x: _gridX(26), y: _gridY(1), type: TrapType.invertGravity));

    // Puerta
    traps.add(Trap(x: _gridX(28), y: _gridY(15), type: TrapType.door));

    return LevelData(
      levelNumber: 6,
      startMessage: "The world turns upside down.",
      startX: _gridX(2),
      startY: _gridY(14),
      tiles: tiles,
      traps: traps,
    );
  }

  static LevelData _level7() {
    List<Tile> tiles = [];
    List<Trap> traps = [];

    // Piso superior - PERO con huecos donde estarán las plataformas colapsables
    for (int i = 0; i < GameConstants.gridWidth; i++) {
      // Omitir las posiciones 23-26 (donde estarán las plataformas colapsables)
      if (i < 23 || i > 26) {
        tiles.add(Tile(x: _gridX(i), y: _gridY(7), type: TileType.platform));
      }
    }

    // Piso inferior
    for (int i = 0; i < GameConstants.gridWidth; i++) {
      tiles.add(Tile(x: _gridX(i), y: _gridY(16), type: TileType.platform));
    }

    // 4 bloques colapsables en el PISO SUPERIOR (posiciones 23-26)
    // Estos están a 5 bloques de distancia de la puerta (28 - 5 = 23)
    // Cuando los pises, caerás hacia la puerta morada de abajo
    for (int i = 23; i <= 26; i++) {
      traps.add(Trap(
        x: _gridX(i),
        y: _gridY(7),  // Mismo nivel que el piso superior
        type: TrapType.collapsingPlatform,
      ));
    }

    // Pinchos estratégicos en el suelo inferior
    for (int i in [8, 12, 16]) {
      traps.add(Trap(x: _gridX(i), y: _gridY(15), type: TrapType.spike));
    }

    // Puerta AZUL arriba (FALSA - te mata)
    traps.add(Trap(x: _gridX(28), y: _gridY(6), type: TrapType.fakeDoor));
    traps.add(Trap(x: _gridX(28), y: _gridY(6), type: TrapType.spike));

    // Puerta MORADA abajo (VERDADERA - salida real)
    traps.add(Trap(x: _gridX(28), y: _gridY(15), type: TrapType.door));

    return LevelData(
      levelNumber: 7,
      startMessage: "Sometimes the easiest path is a lie.",
      startX: _gridX(2),
      startY: _gridY(5),
      tiles: tiles,
      traps: traps,
    );
  }

  static LevelData _level8() {
    List<Tile> tiles = [];
    List<Trap> traps = [];

    // Suelo
    for (int i = 0; i < GameConstants.gridWidth; i++) {
      tiles.add(Tile(x: _gridX(i), y: _gridY(16), type: TileType.platform));
    }

    // Techo gigante que cae
    traps.add(Trap(
      x: _gridX(4),
      y: _gridY(0),
      width: GameConstants.tileSize * 28,
      height: GameConstants.tileSize * 4,
      type: TrapType.fallingCeiling,
    ));

    // Pinchos de proximidad
    for (int i in [10, 17, 24]) {
      traps.add(Trap(x: _gridX(i), y: _gridY(15), type: TrapType.proximitySpike));
    }

    // Puerta
    traps.add(Trap(x: _gridX(30), y: _gridY(15), type: TrapType.door));

    return LevelData(
      levelNumber: 8,
      startMessage: "The silence is closing in...",
      startX: _gridX(2),
      startY: _gridY(14),
      tiles: tiles,
      traps: traps,
    );
  }

  static LevelData _level9() {
    List<Tile> tiles = [];
    List<Trap> traps = [];

    // Suelo
    for (int i = 0; i < GameConstants.gridWidth; i++) {
      tiles.add(Tile(x: _gridX(i), y: _gridY(16), type: TileType.platform));
    }

    // Puente invisible (el camino seguro)
    for (int i = 5; i <= 29; i++) {
      tiles.add(Tile(x: _gridX(i), y: _gridY(13), type: TileType.invisiblePlatform));
    }

    // Plataformas visibles (trampa)
    for (int i = 8; i <= 12; i++) {
      tiles.add(Tile(x: _gridX(i), y: _gridY(14), type: TileType.platform));
    }
    traps.add(Trap(x: _gridX(16), y: _gridY(14), type: TrapType.collapsingPlatform));

    // Puerta
    traps.add(Trap(x: _gridX(28), y: _gridY(8), type: TrapType.door));

    return LevelData(
      levelNumber: 9,
      startMessage: "An ascent into madness.",
      startX: _gridX(2),
      startY: _gridY(14),
      tiles: tiles,
      traps: traps,
    );
  }

  static LevelData _level10() {
    List<Tile> tiles = [];
    List<Trap> traps = [];

    // Suelo
    for (int i = 0; i < GameConstants.gridWidth; i++) {
      tiles.add(Tile(x: _gridX(i), y: _gridY(16), type: TileType.platform));
    }

    // Techo
    for (int i = 0; i < GameConstants.gridWidth; i++) {
      tiles.add(Tile(x: _gridX(i), y: _gridY(0), type: TileType.platform));
    }

    // Techo que cae al inicio
    traps.add(Trap(
      x: _gridX(2),
      y: _gridY(0),
      width: GameConstants.tileSize * 6,
      height: GameConstants.tileSize * 3,
      type: TrapType.fallingCeiling,
    ));

    // Plataformas
    for (int i = 10; i <= 14; i++) {
      traps.add(Trap(x: _gridX(i), y: _gridY(12), type: TrapType.collapsingPlatform));
    }

    // Pinchos de proximidad
    for (int i in [16, 18, 20]) {
      traps.add(Trap(x: _gridX(i), y: _gridY(15), type: TrapType.proximitySpike));
    }

    // Invertir gravedad
    traps.add(Trap(x: _gridX(22), y: _gridY(15), type: TrapType.invertGravity));

    // Invertir controles (en el techo)
    traps.add(Trap(x: _gridX(24), y: _gridY(1), type: TrapType.invertControls));

    // Normalizar gravedad
    traps.add(Trap(x: _gridX(27), y: _gridY(1), type: TrapType.invertGravity));

    // Puerta
    traps.add(Trap(x: _gridX(28), y: _gridY(7), type: TrapType.door));

    return LevelData(
      levelNumber: 10,
      startMessage: "One final echo... Escape now!",
      startX: _gridX(2),
      startY: _gridY(14),
      tiles: tiles,
      traps: traps,
    );
  }
}
