import '../models/daily_log.dart';
import 'date_helpers.dart';

class StreakCalculator {
  static int calculate({
    required String activityId,
    required List<DailyLog> logs,
  }) {
    final completedDates = logs
        .where((log) => log.activityId == activityId && log.completed)
        .map((log) => log.date)
        .toSet();

    if (completedDates.isEmpty) {
      return 0;
    }

    final today = DateHelpers.todayKey();
    final yesterday = DateHelpers.todayKey(
      DateTime.now().subtract(const Duration(days: 1)),
    );

    var cursor = completedDates.contains(today)
        ? today
        : completedDates.contains(yesterday)
            ? yesterday
            : null;

    if (cursor == null) {
      return 0;
    }

    var streak = 0;
    while (completedDates.contains(cursor)) {
      streak++;
      final date = DateTime.parse(cursor).subtract(const Duration(days: 1));
      cursor = DateHelpers.todayKey(date);
    }

    return streak;
  }

  static double completionRate({
    required String activityId,
    required List<DailyLog> logs,
    required List<String> dateKeys,
  }) {
    if (dateKeys.isEmpty) {
      return 0;
    }

    final completedCount = dateKeys.where((date) {
      return logs.any(
        (log) =>
            log.activityId == activityId &&
            log.date == date &&
            log.completed,
      );
    }).length;

    return completedCount / dateKeys.length;
  }
}
