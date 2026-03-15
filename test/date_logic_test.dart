// date_logic_test.dart
// Focused tests for recurring date math and automatic grade label generation.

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

      expect(DateLogic.getGrade(DateTime(2013, 2, 18), today), 'Sec 1');
      expect(DateLogic.getGrade(DateTime(2017, 10, 3), today), 'Gr 2');
    });
  });
}
