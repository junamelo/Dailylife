import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

import '../models/activity.dart';
import '../models/daily_log.dart';
import '../services/storage_service.dart';
import '../utils/date_helpers.dart';
import '../utils/icon_helpers.dart';
import '../utils/streak_calculator.dart';

class ActivityProvider extends ChangeNotifier {
  ActivityProvider(this._storage);

  final StorageService _storage;
  final _uuid = const Uuid();

  List<Activity> _activities = [];
  List<DailyLog> _logs = [];
  bool _isLoading = true;
  bool _isDarkMode = false;

  List<Activity> get activities => List.unmodifiable(_activities);
  List<DailyLog> get logs => List.unmodifiable(_logs);
  bool get isLoading => _isLoading;
  bool get isDarkMode => _isDarkMode;

  String get today => DateHelpers.todayKey();

  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();

    _activities = await _storage.loadActivities();
    _logs = await _storage.loadLogs();
    _isDarkMode = await _storage.loadDarkMode();

    if (_activities.isEmpty) {
      _activities = _defaultActivities();
      await _storage.saveActivities(_activities);
    }

    _isLoading = false;
    notifyListeners();
  }

  List<Activity> _defaultActivities() {
    final now = DateTime.now();
    return [
      Activity(
        id: _uuid.v4(),
        name: 'Sport',
        iconName: 'fitness_center',
        colorValue: IconHelpers.availableColors[0],
        createdAt: now,
      ),
      Activity(
        id: _uuid.v4(),
        name: 'Lecture',
        iconName: 'menu_book',
        colorValue: IconHelpers.availableColors[1],
        createdAt: now,
      ),
      Activity(
        id: _uuid.v4(),
        name: 'Méditation',
        iconName: 'self_improvement',
        colorValue: IconHelpers.availableColors[2],
        createdAt: now,
      ),
      Activity(
        id: _uuid.v4(),
        name: 'Eau',
        iconName: 'water_drop',
        colorValue: IconHelpers.availableColors[3],
        createdAt: now,
      ),
    ];
  }

  bool isCompletedToday(String activityId) {
    return _logs.any(
      (log) =>
          log.activityId == activityId && log.date == today && log.completed,
    );
  }

  int get completedTodayCount {
    return _activities.where((activity) => isCompletedToday(activity.id)).length;
  }

  double get todayProgress {
    if (_activities.isEmpty) {
      return 0;
    }
    return completedTodayCount / _activities.length;
  }

  int streakFor(String activityId) {
    return StreakCalculator.calculate(
      activityId: activityId,
      logs: _logs,
    );
  }

  double weeklyRateFor(String activityId) {
    return StreakCalculator.completionRate(
      activityId: activityId,
      logs: _logs,
      dateKeys: DateHelpers.lastNDays(7),
    );
  }

  Future<void> toggleToday(String activityId) async {
    final existingIndex = _logs.indexWhere(
      (log) => log.activityId == activityId && log.date == today,
    );

    if (existingIndex >= 0) {
      final existing = _logs[existingIndex];
      _logs[existingIndex] = existing.copyWith(completed: !existing.completed);
    } else {
      _logs.add(
        DailyLog(
          id: _uuid.v4(),
          activityId: activityId,
          date: today,
          completed: true,
        ),
      );
    }

    await _storage.saveLogs(_logs);
    notifyListeners();
  }

  Future<void> addActivity({
    required String name,
    required String iconName,
    required int colorValue,
  }) async {
    final activity = Activity(
      id: _uuid.v4(),
      name: name.trim(),
      iconName: iconName,
      colorValue: colorValue,
      createdAt: DateTime.now(),
    );

    _activities = [..._activities, activity];
    await _storage.saveActivities(_activities);
    notifyListeners();
  }

  Future<void> updateActivity(Activity updated) async {
    _activities = _activities
        .map((activity) => activity.id == updated.id ? updated : activity)
        .toList();
    await _storage.saveActivities(_activities);
    notifyListeners();
  }

  Future<void> deleteActivity(String activityId) async {
    _activities = _activities.where((a) => a.id != activityId).toList();
    _logs = _logs.where((log) => log.activityId != activityId).toList();
    await _storage.saveActivities(_activities);
    await _storage.saveLogs(_logs);
    notifyListeners();
  }

  Future<void> setDarkMode(bool value) async {
    _isDarkMode = value;
    await _storage.saveDarkMode(value);
    notifyListeners();
  }
}
