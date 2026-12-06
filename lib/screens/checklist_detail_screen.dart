import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/checklist_provider.dart';

class ChecklistDetailScreen extends StatelessWidget {
  final String scenarioId;
  const ChecklistDetailScreen({super.key, required this.scenarioId});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ChecklistProvider>(context);
    final scenario = provider.scenarios.firstWhere((s) => s.id == scenarioId);

    // Group items by category for cleaner UI (Optional, but good for UX)
    // For MVP simple list:
    
    return Scaffold(
      appBar: AppBar(
        title: Text(scenario.title),
        backgroundColor: Colors.red[800],
      ),
      body: ListView.builder(
        itemCount: scenario.items.length,
        itemBuilder: (context, index) {
          final item = scenario.items[index];
          return CheckboxListTile(
            title: Text(
              item.name,
              style: TextStyle(
                decoration: item.isChecked ? TextDecoration.lineThrough : null,
                color: item.isChecked ? Colors.grey : Colors.black,
              ),
            ),
            subtitle: Text(item.category),
            activeColor: Colors.green,
            value: item.isChecked,
            onChanged: (val) {
              provider.toggleItem(scenarioId, item.id);
            },
          );
        },
      ),
    );
  }
}
