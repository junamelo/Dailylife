import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/activity_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ActivityProvider>(
      builder: (context, provider, _) {
        return ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              'Réglages',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 20),
            Card(
              child: SwitchListTile(
                title: const Text('Mode sombre'),
                subtitle: const Text('Activer le thème sombre'),
                value: provider.isDarkMode,
                onChanged: provider.setDarkMode,
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: ListTile(
                leading: const Icon(Icons.info_outline),
                title: const Text('Daily Tracker'),
                subtitle: Text(
                  'Version 1.0.0\n'
                  '${provider.activities.length} activité(s) • '
                  '${provider.logs.where((log) => log.completed).length} entrées complétées',
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
