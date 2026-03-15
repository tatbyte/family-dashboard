// grade_config.dart
// Shared grade rules parsed from JSON, including cutoff dates and summer labels.

class GradeConfig {
  const GradeConfig({
    required this.cutoffMonth,
    required this.cutoffDay,
    required this.levels,
    required this.summer,
  });

  static final GradeConfig defaults = GradeConfig(
    cutoffMonth: 9,
    cutoffDay: 30,
    levels: const [
      GradeLevel(age: 4, label: 'Pre-K'),
      GradeLevel(age: 5, label: 'Kindergarten'),
      GradeLevel(age: 6, label: 'Grade 1'),
      GradeLevel(age: 7, label: 'Grade 2'),
      GradeLevel(age: 8, label: 'Grade 3'),
      GradeLevel(age: 9, label: 'Grade 4'),
      GradeLevel(age: 10, label: 'Grade 5'),
      GradeLevel(age: 11, label: 'Grade 6'),
      GradeLevel(age: 12, label: 'Grade 7'),
      GradeLevel(age: 13, label: 'Grade 8'),
      GradeLevel(age: 14, label: 'Grade 9'),
      GradeLevel(age: 15, label: 'Grade 10'),
      GradeLevel(age: 16, label: 'Grade 11'),
    ],
    summer: GradeSummerConfig.defaults,
  );

  final int cutoffMonth;
  final int cutoffDay;
  final List<GradeLevel> levels;
  final GradeSummerConfig summer;

  factory GradeConfig.fromJson(dynamic json) {
    if (json is! Map<String, dynamic>) {
      return defaults;
    }

    final int cutoffMonth = _readValidMonth(
      json,
      'cutoff_month',
      defaults.cutoffMonth,
    );
    final int cutoffDay = _readValidDay(
      json,
      'cutoff_day',
      cutoffMonth,
      defaults.cutoffDay,
    );
    final List<GradeLevel> levels = _parseLevels(json['levels']);
    final GradeSummerConfig summer = GradeSummerConfig.fromJson(json['summer']);

    return GradeConfig(
      cutoffMonth: cutoffMonth,
      cutoffDay: cutoffDay,
      levels: levels.isEmpty ? defaults.levels : levels,
      summer: summer,
    );
  }

  String? labelForAge(int age) {
    for (final GradeLevel level in levels) {
      if (level.age == age) {
        return level.label;
      }
    }

    return null;
  }

  static List<GradeLevel> _parseLevels(dynamic rawLevels) {
    if (rawLevels is! List<dynamic>) {
      return defaults.levels;
    }

    final Map<int, GradeLevel> levelsByAge = <int, GradeLevel>{};
    for (final dynamic item in rawLevels) {
      if (item is! Map<String, dynamic>) {
        continue;
      }

      final int? age = _readInt(item, 'age');
      final String? label = _readString(item, 'label');
      if (age == null || age < 0 || label == null || label.isEmpty) {
        continue;
      }

      levelsByAge.putIfAbsent(age, () => GradeLevel(age: age, label: label));
    }

    final List<GradeLevel> levels = levelsByAge.values.toList()
      ..sort(
        (GradeLevel first, GradeLevel second) =>
            first.age.compareTo(second.age),
      );
    return levels;
  }

  static int _readValidMonth(
    Map<String, dynamic> json,
    String key,
    int fallback,
  ) {
    final int? value = _readInt(json, key);
    if (value == null || value < 1 || value > 12) {
      return fallback;
    }

    return value;
  }

  static int _readValidDay(
    Map<String, dynamic> json,
    String key,
    int month,
    int fallback,
  ) {
    final int? value = _readInt(json, key);
    if (value == null || !_isValidMonthDay(month, value)) {
      return fallback;
    }

    return value;
  }

  static int? _readInt(Map<String, dynamic> json, String key) {
    final dynamic value = json[key];
    if (value is int) {
      return value;
    }
    if (value is String) {
      return int.tryParse(value);
    }
    return null;
  }

  static String? _readString(Map<String, dynamic> json, String key) {
    final dynamic value = json[key];
    if (value is String) {
      return value.trim();
    }
    return null;
  }

  static bool _isValidMonthDay(int month, int day) {
    if (month < 1 || month > 12 || day < 1 || day > 31) {
      return false;
    }

    final DateTime probe = DateTime(2024, month, day);
    return probe.month == month && probe.day == day;
  }
}

class GradeLevel {
  const GradeLevel({required this.age, required this.label});

  final int age;
  final String label;
}

class GradeSummerConfig {
  const GradeSummerConfig({
    required this.startMonth,
    required this.startDay,
    required this.endMonth,
    required this.endDay,
    required this.label,
  });

  static const GradeSummerConfig defaults = GradeSummerConfig(
    startMonth: 7,
    startDay: 1,
    endMonth: 8,
    endDay: 31,
    label: 'Summer',
  );

  final int startMonth;
  final int startDay;
  final int endMonth;
  final int endDay;
  final String label;

  factory GradeSummerConfig.fromJson(dynamic json) {
    if (json is! Map<String, dynamic>) {
      return defaults;
    }

    final int startMonth = GradeConfig._readValidMonth(
      json,
      'start_month',
      defaults.startMonth,
    );
    final int startDay = GradeConfig._readValidDay(
      json,
      'start_day',
      startMonth,
      defaults.startDay,
    );
    final int endMonth = GradeConfig._readValidMonth(
      json,
      'end_month',
      defaults.endMonth,
    );
    final int endDay = GradeConfig._readValidDay(
      json,
      'end_day',
      endMonth,
      defaults.endDay,
    );
    final String label =
        GradeConfig._readString(json, 'label') ?? defaults.label;

    return GradeSummerConfig(
      startMonth: startMonth,
      startDay: startDay,
      endMonth: endMonth,
      endDay: endDay,
      label: label.isEmpty ? defaults.label : label,
    );
  }
}
