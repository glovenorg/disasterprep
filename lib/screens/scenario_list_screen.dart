import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/checklist_provider.dart';
import 'checklist_detail_screen.dart';

class ScenarioListScreen extends StatelessWidget {
  const ScenarioListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ChecklistProvider>(context);

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Disaster Prep', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.red[800],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: provider.scenarios.length,
        itemBuilder: (context, index) {
          final scenario = provider.scenarios[index];
          return Card(
            elevation: 2,
            margin: const EdgeInsets.only(bottom: 16),
            child: InkWell(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => ChecklistDetailScreen(scenarioId: scenario.id)));
              },
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.warning_amber_rounded, color: Colors.orange[800], size: 30),
                        const SizedBox(width: 12),
                        Text(scenario.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(scenario.description, style: TextStyle(color: Colors.grey[700])),
                    const SizedBox(height: 16),
                    LinearProgressIndicator(
                      value: scenario.progress,
                      backgroundColor: Colors.grey[200],
                      color: Colors.green,
                      minHeight: 8,
                    ),
                    const SizedBox(height: 8),
                    Text('${(scenario.progress * 100).toInt()}% Prepared', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
