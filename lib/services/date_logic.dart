// date_logic.dart
// Date helpers for ages, recurring events, and automatic grade labels.

import 'package:family_dashboard/models/grade_config.dart';

class DateLogic {
  const DateLogic._();

  static DateTime dateOnly(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  static int getDaysUntilNext(DateTime eventDate, DateTime today) {
    final DateTime normalizedToday = dateOnly(today);
    DateTime nextOccurrence = DateTime(
      normalizedToday.year,
      eventDate.month,
      eventDate.day,
    );

    if (nextOccurrence.isBefore(normalizedToday)) {
      nextOccurrence = DateTime(
        normalizedToday.year + 1,
        eventDate.month,
        eventDate.day,
      );
    }

    return nextOccurrence.difference(normalizedToday).inDays;
  }

  static int calculateAge(DateTime birthDate, DateTime today) {
    final DateTime normalizedToday = dateOnly(today);
    final bool hadBirthdayThisYear =
        normalizedToday.month > birthDate.month ||
        (normalizedToday.month == birthDate.month &&
            normalizedToday.day >= birthDate.day);

    return normalizedToday.year -
        birthDate.year -
        (hadBirthdayThisYear ? 0 : 1);
  }

  static String? getChildGrade(
    DateTime? birthDate,
    DateTime today,
    GradeConfig gradeConfig,
  ) {
    final DateTime normalizedToday = dateOnly(today);
    final int? schoolAge = getChildGradeAge(
      birthDate,
      normalizedToday,
      gradeConfig,
    );
    if (schoolAge == null) {
      return null;
    }

    if (_isInSummer(normalizedToday, gradeConfig.summer)) {
      return '${gradeConfig.summer.label} -> ${gradeConfig.labelForAge(schoolAge)!}';
    }

    return gradeConfig.labelForAge(schoolAge);
  }

  static int? getChildGradeAge(
    DateTime? birthDate,
    DateTime today,
    GradeConfig gradeConfig,
  ) {
    if (birthDate == null) {
      return null;
    }

    final DateTime normalizedToday = dateOnly(today);
    int schoolYear = _schoolYearForDate(normalizedToday, gradeConfig);
    if (_isInSummer(normalizedToday, gradeConfig.summer)) {
      schoolYear += 1;
    }

    final int ageAtCutoff = _ageForSchoolYear(
      birthDate,
      schoolYear,
      gradeConfig,
    );
    return gradeConfig.labelForAge(ageAtCutoff) == null ? null : ageAtCutoff;
  }

  static String formatIsoDate(DateTime date) {
    final String year = date.year.toString().padLeft(4, '0');
    final String month = date.month.toString().padLeft(2, '0');
    final String day = date.day.toString().padLeft(2, '0');
    return '$year-$month-$day';
  }

  static String formatAge(int years) => '${years}y';

  static String formatDays(int days) => '${days}d';

  static int _schoolYearForDate(DateTime today, GradeConfig gradeConfig) {
    final DateTime cutoffThisYear = DateTime(
      today.year,
      gradeConfig.cutoffMonth,
      gradeConfig.cutoffDay,
    );
    return today.isBefore(cutoffThisYear) ? today.year - 1 : today.year;
  }

  static int _ageForSchoolYear(
    DateTime birthDate,
    int schoolYear,
    GradeConfig gradeConfig,
  ) {
    final DateTime cutoff = DateTime(
      schoolYear,
      gradeConfig.cutoffMonth,
      gradeConfig.cutoffDay,
    );
    return calculateAge(birthDate, cutoff);
  }

  static bool _isInSummer(DateTime today, GradeSummerConfig summerConfig) {
    final DateTime start = DateTime(
      today.year,
      summerConfig.startMonth,
      summerConfig.startDay,
    );
    final DateTime end = DateTime(
      today.year,
      summerConfig.endMonth,
      summerConfig.endDay,
    );

    if (!end.isBefore(start)) {
      return !today.isBefore(start) && !today.isAfter(end);
    }

    final DateTime adjustedStart = today.isBefore(start)
        ? DateTime(
            today.year - 1,
            summerConfig.startMonth,
            summerConfig.startDay,
          )
        : start;
    final DateTime adjustedEnd = today.isBefore(start)
        ? end
        : DateTime(today.year + 1, summerConfig.endMonth, summerConfig.endDay);

    return !today.isBefore(adjustedStart) && !today.isAfter(adjustedEnd);
  }
}
