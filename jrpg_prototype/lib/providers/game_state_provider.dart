import 'package:flutter/material.dart';
import '../models/character.dart';
import '../models/item.dart';

enum GamePhase { exploration, dialogue, combat, menu, gameOver }

class GameStateProvider extends ChangeNotifier {
  GamePhase _currentPhase = GamePhase.exploration;

  final List<Character> party = [
    Character(id: 'hero', name: 'Hero', maxHp: 50, maxMp: 20, attack: 15, defense: 10),
    Character(id: 'mage', name: 'Mage', maxHp: 30, maxMp: 50, attack: 5, defense: 5),
  ];

  final Map<Item, int> inventory = {};

  GamePhase get currentPhase => _currentPhase;

  void setPhase(GamePhase phase) {
    if (_currentPhase != phase) {
      _currentPhase = phase;
      notifyListeners();
    }
  }

  void addItem(Item item, {int amount = 1}) {
    inventory[item] = (inventory[item] ?? 0) + amount;
    notifyListeners();
  }

  void useItem(Item item, Character target) {
    if ((inventory[item] ?? 0) > 0 && item.type == ItemType.consumable) {
      target.heal(item.healAmount);
      inventory[item] = inventory[item]! - 1;
      if (inventory[item] == 0) {
        inventory.remove(item);
      }
      notifyListeners();
    }
  }

  bool get isPartyWipedOut => party.every((char) => !char.isAlive);
}
