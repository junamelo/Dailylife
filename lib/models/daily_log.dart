class DailyLog {
  const DailyLog({
    required this.id,
    required this.activityId,
    required this.date,
    required this.completed,
  });

  final String id;
  final String activityId;
  final String date;
  final bool completed;

  DailyLog copyWith({
    String? id,
    String? activityId,
    String? date,
    bool? completed,
  }) {
    return DailyLog(
      id: id ?? this.id,
      activityId: activityId ?? this.activityId,
      date: date ?? this.date,
      completed: completed ?? this.completed,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'activityId': activityId,
      'date': date,
      'completed': completed,
    };
  }

  factory DailyLog.fromJson(Map<String, dynamic> json) {
    return DailyLog(
      id: json['id'] as String,
      activityId: json['activityId'] as String,
      date: json['date'] as String,
      completed: json['completed'] as bool,
    );
  }
}
