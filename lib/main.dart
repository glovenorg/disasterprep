import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/checklist_provider.dart';
import 'screens/scenario_list_screen.dart';

void main() {
  runApp(const DisasterPrepApp());
}

class DisasterPrepApp extends StatelessWidget {
  const DisasterPrepApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ChecklistProvider()),
      ],
      child: MaterialApp(
        title: 'Disaster Prep Checklist',
        theme: ThemeData(
          primarySwatch: Colors.red,
          useMaterial3: true,
        ),
        home: const ScenarioListScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
