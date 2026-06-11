import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/activity_provider.dart';
import '../utils/icon_helpers.dart';
import '../widgets/empty_state.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ActivityProvider>(
      builder: (context, provider, _) {
        if (provider.activities.isEmpty) {
          return const EmptyState(
            icon: Icons.bar_chart_outlined,
            title: 'Pas encore de statistiques',
            subtitle: 'Ajoutez des activités et cochez-les pour voir vos séries.',
          );
        }

        return ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              'Statistiques',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              'Séries et taux de réussite sur 7 jours',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
            const SizedBox(height: 20),
            ...provider.activities.map((activity) {
              final streak = provider.streakFor(activity.id);
              final weeklyRate = provider.weeklyRateFor(activity.id);
              final color = IconHelpers.colorFor(activity.colorValue);
              final percentage = (weeklyRate * 100).round();

              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: color.withValues(alpha: 0.15),
                            child: Icon(
                              IconHelpers.iconFor(activity.iconName),
                              color: color,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              activity.name,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          ),
                          if (streak > 0)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.orange.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                '🔥 $streak j',
                                style: TextStyle(
                                  color: Colors.orange.shade800,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        '7 derniers jours',
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: weeklyRate,
                          minHeight: 10,
                          backgroundColor:
                              Theme.of(context).colorScheme.surfaceContainerHighest,
                          color: color,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '$percentage % de réussite',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Theme.of(context).colorScheme.onSurfaceVariant,
                            ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ],
        );
      },
    );
  }
}
