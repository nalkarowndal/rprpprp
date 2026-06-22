class Character {
  final String id;
  String name;
  int level;
  int currentHp;
  int maxHp;
  int currentMp;
  int maxMp;
  int attack;
  int defense;

  Character({
    required this.id,
    required this.name,
    this.level = 1,
    required this.maxHp,
    required this.maxMp,
    required this.attack,
    required this.defense,
  })  : currentHp = maxHp,
        currentMp = maxMp;

  bool get isAlive => currentHp > 0;

  void takeDamage(int amount) {
    currentHp = (currentHp - amount).clamp(0, maxHp);
  }

  void heal(int amount) {
    currentHp = (currentHp + amount).clamp(0, maxHp);
  }
}
