import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/activity.dart';
import '../models/daily_log.dart';

class StorageService {
  static const _activitiesKey = 'activities';
  static const _logsKey = 'daily_logs';
  static const _darkModeKey = 'dark_mode';

  Future<List<Activity>> loadActivities() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_activitiesKey);
    if (raw == null) {
      return [];
    }

    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((item) => Activity.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<void saveActivities(List<Activity> activities) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(activities.map((item) => item.toJson()).toList());
    await prefs.setString(_activitiesKey, encoded);
  }

  Future<List<DailyLog>> loadLogs() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_logsKey);
    if (raw == null) {
      return [];
    }

    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((item) => DailyLog.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<void saveLogs(List<DailyLog> logs) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(logs.map((item) => item.toJson()).toList());
    await prefs.setString(_logsKey, encoded);
  }

  Future<bool> loadDarkMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_darkModeKey) ?? false;
  }

  Future<void> saveDarkMode(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_darkModeKey, value);
  }
}
