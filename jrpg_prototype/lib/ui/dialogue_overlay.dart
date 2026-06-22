import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/game_state_provider.dart';
import '../data/dialogue_data.dart';

class DialogueOverlay extends StatefulWidget {
  const DialogueOverlay({Key? key}) : super(key: key);

  @override
  _DialogueOverlayState createState() => _DialogueOverlayState();
}

class _DialogueOverlayState extends State<DialogueOverlay> {
  int _currentIndex = 0;
  final List<String> _currentDialogue = DialogueData.npcDialogues['villager_1']!;

  void _nextDialogue(BuildContext context) {
    if (_currentIndex < _currentDialogue.length - 1) {
      setState(() {
        _currentIndex++;
      });
    } else {
      Provider.of<GameStateProvider>(context, listen: false).setPhase(GamePhase.exploration);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _nextDialogue(context),
      child: Container(
        color: Colors.black54,
        child: Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            margin: const EdgeInsets.all(16.0),
            padding: const EdgeInsets.all(24.0),
            width: double.infinity,
            height: 150,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8.0),
              border: Border.all(color: Colors.black, width: 4.0),
            ),
            child: Text(
              _currentDialogue[_currentIndex],
              style: const TextStyle(fontSize: 20, color: Colors.black),
            ),
          ),
        ),
      ),
    );
  }
}
