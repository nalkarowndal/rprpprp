enum ItemType { consumable, keyItem, equipment }

class Item {
  final String id;
  final String name;
  final String description;
  final ItemType type;
  final int healAmount;

  const Item({
    required this.id,
    required this.name,
    required this.description,
    this.type = ItemType.consumable,
    this.healAmount = 0,
  });
}
