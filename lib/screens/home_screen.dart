import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/activity_provider.dart';
import '../utils/date_helpers.dart';
import '../widgets/activity_tile.dart';
import '../widgets/daily_progress_header.dart';
import '../widgets/empty_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ActivityProvider>(
      builder: (context, provider, _) {
        if (provider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (provider.activities.isEmpty) {
          return const EmptyState(
            icon: Icons.today_outlined,
            title: 'Aucune activité',
            subtitle:
                'Ajoutez vos activités dans l\'onglet Activités pour commencer.',
          );
        }

        return ListView(
          padding: const EdgeInsets.all(20),
          children: [
            DailyProgressHeader(
              completed: provider.completedTodayCount,
              total: provider.activities.length,
              progress: provider.todayProgress,
              dateLabel: DateHelpers.formatDisplayDate(),
            ),
            const SizedBox(height: 24),
            Text(
              'Mes activités',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            ...provider.activities.map(
              (activity) => ActivityTile(
                activity: activity,
                completed: provider.isCompletedToday(activity.id),
                streak: provider.streakFor(activity.id),
                onToggle: () => provider.toggleToday(activity.id),
              ),
            ),
            if (provider.completedTodayCount == provider.activities.length &&
                provider.activities.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  '🎉 Bravo ! Journée complète.',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                  textAlign: TextAlign.center,
                ),
              )
            else if (provider.completedTodayCount == 0)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  'Chaque petit pas compte. Cochez une activité pour démarrer.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                  textAlign: TextAlign.center,
                ),
              ),
          ],
        );
      },
    );
  }
}
