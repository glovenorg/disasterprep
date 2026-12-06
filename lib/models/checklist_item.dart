class ChecklistItem {
  final String id;
  final String name;
  bool isChecked;
  final String category; // e.g., 'Water', 'Food', 'Gear'

  ChecklistItem({
    required this.id,
    required this.name,
    this.isChecked = false,
    required this.category,
  });
}

class Scenario {
  final String id;
  final String title;
  final String description;
  final List<ChecklistItem> items;

  Scenario({required this.id, required this.title, required this.description, required this.items});

  int get completedCount => items.where((i) => i.isChecked).length;
  double get progress => items.isEmpty ? 0 : completedCount / items.length;
}
