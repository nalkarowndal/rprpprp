import 'package:flame/game.dart';
import 'package:flame/input.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'components/player.dart';
import 'components/map_component.dart';
import '../providers/game_state_provider.dart';

class JRPGGame extends FlameGame with KeyboardEvents, HasCollisionDetection {
  final GameStateProvider gameState;
  late Player player;
  late MapComponent mapComponent;

  JRPGGame(this.gameState);

  @override
  Future<void> onLoad() async {
    super.onLoad();
    
    mapComponent = MapComponent();
    add(mapComponent);

    player = Player();
    add(player);
  }

  @override
  KeyEventResult onKeyEvent(RawKeyEvent event, Set<LogicalKeyboardKey> keysPressed) {
    if (gameState.currentPhase != GamePhase.exploration) {
      return KeyEventResult.ignored;
    }

    if (event is RawKeyDownEvent) {
      if (keysPressed.contains(LogicalKeyboardKey.arrowUp)) {
        player.move(Vector2(0, -1));
      } else if (keysPressed.contains(LogicalKeyboardKey.arrowDown)) {
        player.move(Vector2(0, 1));
      } else if (keysPressed.contains(LogicalKeyboardKey.arrowLeft)) {
        player.move(Vector2(-1, 0));
      } else if (keysPressed.contains(LogicalKeyboardKey.arrowRight)) {
        player.move(Vector2(1, 0));
      } else if (keysPressed.contains(LogicalKeyboardKey.space)) {
        gameState.setPhase(GamePhase.dialogue);
      }
    }
    return KeyEventResult.handled;
  }
}
