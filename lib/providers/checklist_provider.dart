import 'package:flutter/material.dart';
import '../models/checklist_item.dart';

class ChecklistProvider with ChangeNotifier {
  final List<Scenario> _scenarios = [
    Scenario(
      id: '1',
      title: 'Earthquake',
      description: 'Prepare for seismic activity and aftershocks.',
      items: [
        ChecklistItem(id: '1', name: 'Water (1 gallon/person/day)', category: 'Essentials'),
        ChecklistItem(id: '2', name: 'Non-perishable food (3 days)', category: 'Essentials'),
        ChecklistItem(id: '3', name: 'Flashlight + Batteries', category: 'Gear'),
        ChecklistItem(id: '4', name: 'First Aid Kit', category: 'Health'),
        ChecklistItem(id: '5', name: 'Turn off gas valve', category: 'Action'),
      ],
    ),
    Scenario(
      id: '2',
      title: 'Hurricane / Flood',
      description: 'Evacuation readiness and waterproofing.',
      items: [
        ChecklistItem(id: '6', name: 'Evacuation Route Plan', category: 'Action'),
        ChecklistItem(id: '7', name: 'Waterproof Document Bag', category: 'Gear'),
        ChecklistItem(id: '8', name: 'Emergency Radio', category: 'Gear'),
        ChecklistItem(id: '9', name: 'Cash (Small bills)', category: 'Essentials'),
      ],
    ),
  ];

  List<Scenario> get scenarios => _scenarios;

  void toggleItem(String scenarioId, String itemId) {
    final scenario = _scenarios.firstWhere((s) => s.id == scenarioId);
    final item = scenario.items.firstWhere((i) => i.id == itemId);
    item.isChecked = !item.isChecked;
    notifyListeners();
  }
}
