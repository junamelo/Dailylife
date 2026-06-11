import 'package:flutter/material.dart';

class IconHelpers {
  static const availableIcons = <String, IconData>{
    'fitness_center': Icons.fitness_center,
    'menu_book': Icons.menu_book,
    'self_improvement': Icons.self_improvement,
    'water_drop': Icons.water_drop,
    'directions_walk': Icons.directions_walk,
    'bedtime': Icons.bedtime,
    'restaurant': Icons.restaurant,
    'psychology': Icons.psychology,
    'music_note': Icons.music_note,
    'code': Icons.code,
  };

  static const availableColors = <int>[
    0xFF4CAF50,
    0xFF2196F3,
    0xFF9C27B0,
    0xFF00BCD4,
    0xFFFF9800,
    0xFFE91E63,
    0xFF795548,
    0xFF607D8B,
  ];

  static IconData iconFor(String iconName) {
    return availableIcons[iconName] ?? Icons.check_circle_outline;
  }

  static Color colorFor(int colorValue) {
    return Color(colorValue);
  }
}
