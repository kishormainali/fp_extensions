import 'dart:ui';
import 'package:flutter_test/flutter_test.dart';
import 'package:fp_extensions/fp_extensions.dart';

void main() {
  timeAgoTests();
  test('ordinalDay', () {
    String o(int d) => DateTime(2025, 12, d).ordinalDay();
    expect(
      [1, 2, 3, 4, 11, 12, 13, 21, 22, 23, 24, 30, 31].map(o).toList(),
      [
        '1st',
        '2nd',
        '3rd',
        '4th',
        '11th',
        '12th',
        '13th',
        '21st',
        '22nd',
        '23rd',
        '24th',
        '30th',
        '31st',
      ],
    );
  });

  test('formatOrdinal', () {
    final d = DateTime(2025, 12, 2);
    expect(d.formatOrdinal('MMMM do, y'), 'December 2nd, 2025');
    expect(d.formatOrdinal("EEE do 'do' MMM"), "Tue 2nd do Dec");
  });
}

void timeAgoTests() {
  group('timeAgo', () {
    final now = DateTime.now();
    test('past gets suffix', () {
      expect(now.subtract(const Duration(minutes: 10)).timeAgo(),
          '10 minutes ago');
      expect(now.subtract(const Duration(hours: 5)).timeAgo(), '5 hours ago');
      expect(now.subtract(const Duration(days: 3)).timeAgo(), '3 days ago');
    });
    test('future gets prefix', () {
      expect(now.add(const Duration(minutes: 10, seconds: 5)).timeAgo(),
          'in 10 minutes');
      expect(now.add(const Duration(days: 3, hours: 1)).timeAgo(), 'in 3 days');
    });
    test('localized', () {
      final past = now.subtract(const Duration(hours: 5));
      expect(past.timeAgo(const Locale('es')), 'hace 5 horas');
      expect(past.timeAgo(const Locale('fr')), 'il y a 5 heures');
      expect(past.timeAgo(const Locale('de')), 'vor 5 Stunden');
      expect(past.timeAgo(const Locale('xx')), '5 hours ago');
      expect(
        now.add(const Duration(days: 3, hours: 1)).timeAgo(const Locale('es')),
        'en 3 días',
      );
    });
    test('register custom language', () {
      TimeAgoMessages.register('zz', const _ZzMessages());
      expect(
        now.subtract(const Duration(hours: 5)).timeAgo(const Locale('zz')),
        'zz5h<',
      );
    });
    test('custom affixes', () {
      expect(now.subtract(const Duration(hours: 5)).timeAgo(null, null, 'back'),
          '5 hours back');
      expect(
          now
              .add(const Duration(hours: 5, minutes: 1))
              .timeAgo(null, null, 'ago', 'after'),
          'after 5 hours');
      expect(now.subtract(const Duration(hours: 5)).timeAgo(null, null, ''),
          '5 hours');
    });
  });
}

class _ZzMessages extends EnTimeAgoMessages {
  const _ZzMessages();
  @override
  String past(String text) => 'zz${text.replaceAll(' hours', 'h')}<';
}
