import 'package:flutter/material.dart';
import 'package:flame/game.dart';
import 'package:provider/provider.dart';
import 'providers/game_state_provider.dart';
import 'game/jrpg_game.dart';
import 'ui/dialogue_overlay.dart';
import 'ui/combat_overlay.dart';
import 'ui/menu_overlay.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => GameStateProvider(),
      child: const JRPGApp(),
    ),
  );
}

class JRPGApp extends StatelessWidget {
  const JRPGApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'JRPG Prototype',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const GameScreen(),
    );
  }
}

class GameScreen extends StatelessWidget {
  const GameScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final gameState = Provider.of<GameStateProvider>(context);

    return Scaffold(
      body: Stack(
        children: [
          GameWidget(
            game: JRPGGame(gameState),
          ),

          if (gameState.currentPhase == GamePhase.dialogue)
            const DialogueOverlay(),
          if (gameState.currentPhase == GamePhase.combat)
            const CombatOverlay(),
          if (gameState.currentPhase == GamePhase.menu)
            const MenuOverlay(),

          if (gameState.currentPhase == GamePhase.exploration)
            Positioned(
              top: 16,
              right: 16,
              child: FloatingActionButton(
                mini: true,
                child: const Icon(Icons.menu),
                onPressed: () {
                  gameState.setPhase(GamePhase.menu);
                },
              ),
            ),
            
          if (gameState.currentPhase == GamePhase.exploration)
            Positioned(
              bottom: 16,
              right: 16,
              child: FloatingActionButton(
                child: const Icon(Icons.flash_on),
                onPressed: () {
                  gameState.setPhase(GamePhase.combat);
                },
              ),
            ),
        ],
      ),
    );
  }
}
