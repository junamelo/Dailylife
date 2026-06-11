import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/activity.dart';
import '../providers/activity_provider.dart';
import '../utils/icon_helpers.dart';
import '../widgets/empty_state.dart';
import '../widgets/streak_chip.dart';

class ActivitiesScreen extends StatelessWidget {
  const ActivitiesScreen({super.key});

  static Future<void> showActivityDialog(
    BuildContext context, {
    Activity? activity,
  }) async {
    final provider = context.read<ActivityProvider>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Supprimer l\'activité ?'),
        content: Text(
          '« ${activity.name} » et son historique seront supprimés.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      await provider.deleteActivity(activity.id);
    }
  }

  Future<void> _showActivityDialog(
    BuildContext context, {
    Activity? activity,
  }) async {
    final provider = context.read<ActivityProvider>();
    final nameController = TextEditingController(text: activity?.name ?? '');
    var selectedIcon = activity?.iconName ?? IconHelpers.availableIcons.keys.first;
    var selectedColor =
        activity?.colorValue ?? IconHelpers.availableColors.first;
    final isEditing = activity != null;

    await showDialog<void>(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: Text(isEditing ? 'Modifier l\'activité' : 'Nouvelle activité'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextField(
                      controller: nameController,
                      autofocus: true,
                      decoration: const InputDecoration(
                        labelText: 'Nom',
                        hintText: 'Ex : Sport, Lecture…',
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Icône',
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: IconHelpers.availableIcons.entries.map((entry) {
                        final isSelected = selectedIcon == entry.key;
                        return ChoiceChip(
                          selected: isSelected,
                          label: Icon(entry.value),
                          onSelected: (_) {
                            setState(() => selectedIcon = entry.key);
                          },
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Couleur',
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: IconHelpers.availableColors.map((colorValue) {
                        final isSelected = selectedColor == colorValue;
                        return GestureDetector(
                          onTap: () => setState(() => selectedColor = colorValue),
                          child: Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: Color(colorValue),
                              shape: BoxShape.circle,
                              border: isSelected
                                  ? Border.all(
                                      color: Theme.of(context).colorScheme.onSurface,
                                      width: 3,
                                    )
                                  : null,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Annuler'),
                ),
                FilledButton(
                  onPressed: () async {
                    final name = nameController.text.trim();
                    if (name.isEmpty) {
                      return;
                    }

                    if (isEditing) {
                      await provider.updateActivity(
                        activity.copyWith(
                          name: name,
                          iconName: selectedIcon,
                          colorValue: selectedColor,
                        ),
                      );
                    } else {
                      await provider.addActivity(
                        name: name,
                        iconName: selectedIcon,
                        colorValue: selectedColor,
                      );
                    }

                    if (context.mounted) {
                      Navigator.pop(context);
                    }
                  },
                  child: Text(isEditing ? 'Enregistrer' : 'Ajouter'),
                ),
              ],
            );
          },
        );
      },
    );

    nameController.dispose();
  }
}
