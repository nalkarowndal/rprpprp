import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/game_state_provider.dart';

class CombatOverlay extends StatelessWidget {
  const CombatOverlay({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final gameState = Provider.of<GameStateProvider>(context);

    return Container(
      color: Colors.black, // Combat background
      child: Column(
        children: [
          Expanded(
            flex: 2,
            child: Center(
              child: Container(
                width: 100,
                height: 100,
                color: Colors.red,
                child: const Center(
                  child: Text(
                    "Slime",
                    style: TextStyle(color: Colors.white, fontSize: 20),
                    textDirection: TextDirection.ltr,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Container(
              color: Colors.blue[900],
              padding: const EdgeInsets.all(16.0),
              child: Row(
                textDirection: TextDirection.ltr,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: gameState.party.map((char) {
                        return Text(
                          "${char.name} HP: ${char.currentHp}/${char.maxHp} MP: ${char.currentMp}/${char.maxMp}",
                          style: const TextStyle(color: Colors.white, fontSize: 16),
                          textDirection: TextDirection.ltr,
                        );
                      }).toList(),
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          gameState.setPhase(GamePhase.exploration);
                        },
                        child: const Text("Attack"),
                      ),
                      const SizedBox(height: 8),
                      ElevatedButton(
                        onPressed: () {
                          gameState.setPhase(GamePhase.exploration);
                        },
                        child: const Text("Flee"),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
