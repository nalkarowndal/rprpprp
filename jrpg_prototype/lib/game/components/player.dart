import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class Player extends PositionComponent {
  static const double tileSize = 32.0;

  Player() : super(size: Vector2.all(tileSize), position: Vector2(tileSize * 5, tileSize * 5));

  @override
  void render(Canvas canvas) {
    canvas.drawRect(size.toRect(), Paint()..color = Colors.blue);
  }

  void move(Vector2 direction) {
    position += direction * tileSize;
  }
}
