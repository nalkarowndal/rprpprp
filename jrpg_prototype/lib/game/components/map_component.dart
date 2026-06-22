import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class MapComponent extends PositionComponent {
  static const int rows = 15;
  static const int cols = 20;
  static const double tileSize = 32.0;

  MapComponent() : super(size: Vector2(cols * tileSize, rows * tileSize));

  @override
  void render(Canvas canvas) {
    final paint = Paint()..color = Colors.green;
    canvas.drawRect(size.toRect(), paint);

    final linePaint = Paint()
      ..color = Colors.black12
      ..strokeWidth = 1.0;

    for (int i = 0; i <= rows; i++) {
      canvas.drawLine(Offset(0, i * tileSize), Offset(size.x, i * tileSize), linePaint);
    }
    for (int j = 0; j <= cols; j++) {
      canvas.drawLine(Offset(j * tileSize, 0), Offset(j * tileSize, size.y), linePaint);
    }
  }
}
