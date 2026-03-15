// date_logic.dart
// Date helpers for ages, recurring events, and automatic grade labels.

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

  static String getGrade(DateTime birthDate, DateTime today) {
    final int schoolYear = today.month >= 9 ? today.year : today.year - 1;
    final DateTime cutoff = DateTime(schoolYear, 9, 30);
    final int age = calculateAge(birthDate, cutoff);

    if (age < 4) {
      return 'Daycare';
    }
    if (age == 4) {
      return 'Mat 4';
    }
    if (age == 5) {
      return 'Mat 5';
    }
    if (age >= 6 && age <= 11) {
      return 'Gr ${age - 5}';
    }
    if (age >= 12 && age <= 16) {
      return 'Sec ${age - 11}';
    }
    return 'Adult';
  }

  static String formatIsoDate(DateTime date) {
    final String year = date.year.toString().padLeft(4, '0');
    final String month = date.month.toString().padLeft(2, '0');
    final String day = date.day.toString().padLeft(2, '0');
    return '$year-$month-$day';
  }

  static String formatAge(int years) => '${years}y';

  static String formatDays(int days) => '${days}d';
}
