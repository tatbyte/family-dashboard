// date_logic_test.dart
// Focused tests for recurring date math and automatic grade label generation.

import 'package:family_dashboard/models/grade_config.dart';
import 'package:family_dashboard/services/date_logic.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('DateLogic', () {
    test(
      'calculates days until the next occurrence using the current year',
      () {
        final DateTime today = DateTime(2026, 3, 15);
        final DateTime birthday = DateTime(1988, 11, 8);

        expect(DateLogic.getDaysUntilNext(birthday, today), 238);
      },
    );

    test('keeps same-day events at zero days remaining', () {
      final DateTime today = DateTime(2026, 3, 15);
      final DateTime sameDay = DateTime(2015, 3, 15);

      expect(DateLogic.getDaysUntilNext(sameDay, today), 0);
    });

    test('calculates age with birthday awareness', () {
      final DateTime today = DateTime(2026, 3, 15);

      expect(DateLogic.calculateAge(DateTime(1988, 3, 14), today), 38);
      expect(DateLogic.calculateAge(DateTime(1991, 11, 8), today), 34);
    });

    test('matches automatic grade cutoffs before September', () {
      final DateTime today = DateTime(2026, 3, 15);

      expect(
        DateLogic.getChildGrade(
          DateTime(2013, 2, 18),
          today,
          GradeConfig.defaults,
        ),
        'Grade 7',
      );
      expect(
        DateLogic.getChildGrade(
          DateTime(2017, 10, 3),
          today,
          GradeConfig.defaults,
        ),
        'Grade 2',
      );
    });

    test('shows summer with the next grade during the configured window', () {
      final DateTime today = DateTime(2026, 7, 15);

      expect(
        DateLogic.getChildGrade(
          DateTime(2013, 2, 18),
          today,
          GradeConfig.defaults,
        ),
        'Summer -> Grade 8',
      );
      expect(
        DateLogic.getChildGrade(
          DateTime(2017, 10, 3),
          today,
          GradeConfig.defaults,
        ),
        'Summer -> Grade 3',
      );
    });

    test('uses the cutoff day itself for the new school year', () {
      final DateTime today = DateTime(2026, 9, 30);

      expect(
        DateLogic.getChildGrade(
          DateTime(2017, 10, 3),
          today,
          GradeConfig.defaults,
        ),
        'Grade 3',
      );
    });

    test('returns null when birth date is missing', () {
      expect(
        DateLogic.getChildGrade(
          null,
          DateTime(2026, 3, 15),
          GradeConfig.defaults,
        ),
        isNull,
      );
    });

    test('falls back to defaults when grade config is malformed', () {
      final GradeConfig config = GradeConfig.fromJson({
        'cutoff_month': 99,
        'cutoff_day': 99,
        'levels': 'bad',
        'summer': {'start_month': 99},
      });

      expect(
        DateLogic.getChildGrade(
          DateTime(2013, 2, 18),
          DateTime(2026, 3, 15),
          config,
        ),
        'Grade 7',
      );
    });

    test('returns the display school age used for badge colors', () {
      expect(
        DateLogic.getChildGradeAge(
          DateTime(2021, 7, 16),
          DateTime(2026, 3, 15),
          GradeConfig.defaults,
        ),
        4,
      );
      expect(
        DateLogic.getChildGradeAge(
          DateTime(2013, 2, 18),
          DateTime(2026, 7, 15),
          GradeConfig.defaults,
        ),
        13,
      );
    });
  });
}
