import '../constants.dart';

class Tile {
  final double x;
  final double y;
  final double width;
  final double height;
  final TileType type;

  Tile({
    required this.x,
    required this.y,
    this.width = GameConstants.tileSize,
    this.height = GameConstants.tileSize,
    required this.type,
  });

  bool isSolid() {
    return type == TileType.platform || type == TileType.invisiblePlatform;
  }

  bool isVisible() {
    return type != TileType.invisiblePlatform;
  }
}
