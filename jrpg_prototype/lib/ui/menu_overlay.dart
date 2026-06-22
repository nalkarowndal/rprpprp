import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/game_state_provider.dart';

class MenuOverlay extends StatelessWidget {
  const MenuOverlay({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final gameState = Provider.of<GameStateProvider>(context);

    return Container(
      color: Colors.black87,
      padding: const EdgeInsets.all(32.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Menu", style: TextStyle(color: Colors.white, fontSize: 32), textDirection: TextDirection.ltr),
          const SizedBox(height: 20),
          Expanded(
            child: ListView(
              children: gameState.party.map((char) {
                return Card(
                  child: ListTile(
                    title: Text(char.name),
                    subtitle: Text("Level: ${char.level} | HP: ${char.currentHp}/${char.maxHp} | MP: ${char.currentMp}/${char.maxMp}"),
                    trailing: Text("ATK: ${char.attack} | DEF: ${char.defense}"),
                  ),
                );
              }).toList(),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              gameState.setPhase(GamePhase.exploration);
            },
            child: const Text("Close Menu"),
          ),
        ],
      ),
    );
  }
}
