import 'package:intl/intl.dart';

class DateHelpers {
  static String todayKey([DateTime? date]) {
    final value = date ?? DateTime.now();
    return DateFormat('yyyy-MM-dd').format(value);
  }

  static String formatDisplayDate([DateTime? date]) {
    final value = date ?? DateTime.now();
    return DateFormat('EEEE d MMMM', 'fr_FR').format(value);
  }

  static String formatShortDate(String dateKey) {
    final date = DateTime.parse(dateKey);
    return DateFormat('EEE d MMM', 'fr_FR').format(date);
  }

  static List<String> lastNDays(int count) {
    final today = DateTime.now();
    return List.generate(count, (index) {
      final date = today.subtract(Duration(days: count - 1 - index));
      return todayKey(date);
    });
  }
}
