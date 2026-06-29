@Tags(['model'])
library;

import 'package:claude_testing/src/feature/activity/models/activity_day.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ActivityDay', () {
    test('normalizes date to local midnight', () {
      final day = ActivityDay(date: DateTime(2026, 6, 1, 14, 37, 9), count: 3);
      expect(day.date, DateTime(2026, 6, 1));
    });

    test('value equality keys on day + count', () {
      final a = ActivityDay(date: DateTime(2026, 6, 1, 9), count: 2);
      final b = ActivityDay(date: DateTime(2026, 6, 1, 23), count: 2);
      // Same calendar day and count → equal despite different times.
      expect(a, equals(b));
      expect(a.hashCode, equals(b.hashCode));
    });

    test('differs when count differs', () {
      final a = ActivityDay(date: DateTime(2026, 6, 1), count: 2);
      final b = ActivityDay(date: DateTime(2026, 6, 1), count: 5);
      expect(a, isNot(equals(b)));
    });

    test('differs when day differs', () {
      final a = ActivityDay(date: DateTime(2026, 6, 1), count: 2);
      final b = ActivityDay(date: DateTime(2026, 6, 2), count: 2);
      expect(a, isNot(equals(b)));
    });
  });
}
