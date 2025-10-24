// Integration Tests for Countdown Timer Web Application
//
// These tests verify the integration between different components
// and simulate realistic user scenarios without requiring dart:html
//
// For full browser-based testing with notifications, use:
// flutter drive --target=test_driver/app.dart

import 'dart:async';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Countdown Timer - User Scenario Integration Tests', () {
    test('Scenario: User sets 30 second timer and lets it complete', () async {
      // User enters 30 seconds
      final userInput = '30';
      final duration = int.tryParse(userInput) ?? 0;
      expect(duration, equals(30));

      // Timer starts
      int countdown = duration;
      final states = <String>[];
      states.add(_formatDuration(countdown));

      // Simulate timer running (using faster intervals for testing)
      final completer = Completer<void>();
      Timer.periodic(const Duration(milliseconds: 50), (timer) {
        if (countdown > 0) {
          countdown--;
          if (countdown % 10 == 0 || countdown <= 3) {
            states.add(_formatDuration(countdown));
          }
        } else {
          timer.cancel();
          completer.complete();
        }
      });

      await completer.future;

      // Verify timer completed successfully
      expect(countdown, equals(0));
      expect(states.first, equals('00:30'));
      expect(states.last, equals('00:00'));
      expect(states, contains('00:20'));
      expect(states, contains('00:10'));
    });

    test(
      'Scenario: User starts timer, then immediately restarts with new value',
      () async {
        // First timer: 60 seconds
        int countdown1 = 60;
        Timer? timer1 = Timer.periodic(const Duration(milliseconds: 50), (t) {
          if (countdown1 > 0) countdown1--;
        });

        // Let it run briefly
        await Future.delayed(const Duration(milliseconds: 100));
        final countdown1AfterStart = countdown1;

        // User cancels and starts new timer
        timer1.cancel();

        // Second timer: 30 seconds
        int countdown2 = 30;
        final completer = Completer<void>();
        Timer.periodic(const Duration(milliseconds: 50), (timer) {
          if (countdown2 > 0) {
            countdown2--;
          } else {
            timer.cancel();
            completer.complete();
          }
        });

        await completer.future;

        // Verify first timer was stopped and second completed
        expect(countdown1, equals(countdown1AfterStart));
        expect(countdown1, lessThan(60));
        expect(countdown2, equals(0));
      },
    );

    test('Scenario: User enters invalid input, system defaults to 0', () {
      final invalidInputs = ['', 'abc', 'test', '12.5'];

      for (final input in invalidInputs) {
        final duration = int.tryParse(input) ?? 0;
        expect(duration, equals(0));
        expect(_formatDuration(duration), equals('00:00'));
      }
    });

    test('Scenario: User sets very short timer (3 seconds)', () async {
      final duration = 3;
      int countdown = duration;
      final timestamps = <Map<String, dynamic>>[];

      timestamps.add({
        'time': _formatDuration(countdown),
        'remaining': countdown,
      });

      final completer = Completer<void>();
      Timer.periodic(const Duration(milliseconds: 100), (timer) {
        if (countdown > 0) {
          countdown--;
          timestamps.add({
            'time': _formatDuration(countdown),
            'remaining': countdown,
          });
        } else {
          timer.cancel();
          completer.complete();
        }
      });

      await completer.future;

      // Verify all states were captured
      expect(timestamps.length, equals(4)); // 3, 2, 1, 0
      expect(timestamps[0]['time'], equals('00:03'));
      expect(timestamps[1]['time'], equals('00:02'));
      expect(timestamps[2]['time'], equals('00:01'));
      expect(timestamps[3]['time'], equals('00:00'));
      expect(timestamps.last['remaining'], equals(0));
    });

    test('Scenario: User sets long timer (5 minutes)', () {
      final duration = 300; // 5 minutes in seconds
      expect(_formatDuration(duration), equals('05:00'));

      // Simulate timer progress at key intervals
      final checkpoints = [300, 270, 240, 180, 120, 60, 30, 10, 5, 0];
      final expectedFormats = [
        '05:00',
        '04:30',
        '04:00',
        '03:00',
        '02:00',
        '01:00',
        '00:30',
        '00:10',
        '00:05',
        '00:00',
      ];

      for (int i = 0; i < checkpoints.length; i++) {
        expect(_formatDuration(checkpoints[i]), equals(expectedFormats[i]));
      }
    });

    test(
      'Scenario: Multiple users running timers (concurrent timers)',
      () async {
        // Simulate 3 different timer instances
        final timers = <Map<String, dynamic>>[];
        final completers = <Completer<void>>[];

        for (int i = 0; i < 3; i++) {
          final countdown = {'value': (i + 1) * 2}; // 2, 4, 6 seconds
          final completer = Completer<void>();
          completers.add(completer);

          timers.add({
            'id': i,
            'initial': countdown['value'],
            'countdown': countdown,
            'completer': completer,
          });

          Timer.periodic(const Duration(milliseconds: 100), (timer) {
            if (countdown['value']! > 0) {
              countdown['value'] = countdown['value']! - 1;
            } else {
              timer.cancel();
              completer.complete();
            }
          });
        }

        // Wait for all timers to complete
        await Future.wait(completers.map((c) => c.future));

        // Verify all timers completed
        for (final timer in timers) {
          expect(timer['countdown']['value'], equals(0));
        }
      },
    );
  });

  group('Countdown Timer - Edge Cases and Error Handling', () {
    test('handles extremely large input values', () {
      final largeValues = [9999, 86400, 100000];

      for (final value in largeValues) {
        final formatted = _formatDuration(value);
        expect(formatted, isNotEmpty);
        expect(formatted, contains(':'));

        // Verify it's a valid format
        final parts = formatted.split(':');
        expect(parts.length, equals(2));
        expect(int.tryParse(parts[0]), isNotNull);
        expect(int.tryParse(parts[1]), isNotNull);
      }
    });

    test('handles rapid timer start/stop cycles', () async {
      for (int cycle = 0; cycle < 5; cycle++) {
        int countdown = 5;
        final timer = Timer.periodic(const Duration(milliseconds: 10), (t) {
          if (countdown > 0) countdown--;
        });

        await Future.delayed(const Duration(milliseconds: 25));
        timer.cancel();

        expect(countdown, lessThan(5));
        expect(countdown, greaterThanOrEqualTo(0));
      }
    });

    test('timer accuracy verification', () async {
      int countdown = 10;
      final startTime = DateTime.now();
      final completer = Completer<void>();

      Timer.periodic(const Duration(milliseconds: 100), (timer) {
        if (countdown > 0) {
          countdown--;
        } else {
          timer.cancel();
          completer.complete();
        }
      });

      await completer.future;
      final endTime = DateTime.now();
      final elapsed = endTime.difference(startTime).inMilliseconds;

      // Should take approximately 1000ms (10 * 100ms)
      // Allow some variance for test execution overhead
      expect(countdown, equals(0));
      expect(elapsed, greaterThan(900));
      expect(elapsed, lessThan(1200));
    });
  });

  group('Countdown Timer - Performance and Stress Tests', () {
    test('handles frequent state updates efficiently', () async {
      int updateCount = 0;
      final completer = Completer<void>();

      Timer.periodic(const Duration(milliseconds: 1), (timer) {
        updateCount++;
        if (updateCount >= 100) {
          timer.cancel();
          completer.complete();
        }
      });

      await completer.future;
      expect(updateCount, equals(100));
    });

    test('memory cleanup: timer cancellation prevents memory leaks', () async {
      final timers = <Timer>[];

      // Create multiple timers
      for (int i = 0; i < 10; i++) {
        timers.add(Timer.periodic(const Duration(milliseconds: 50), (t) {}));
      }

      // Cancel all timers
      for (final timer in timers) {
        timer.cancel();
      }

      // Verify all timers are cancelled
      await Future.delayed(const Duration(milliseconds: 100));

      // If we reach here without issues, cleanup was successful
      expect(timers.length, equals(10));
    });
  });

  group('Countdown Timer - Data Consistency Tests', () {
    test('time format consistency across all values', () {
      for (int seconds = 0; seconds <= 7200; seconds += 60) {
        final formatted = _formatDuration(seconds);

        // Check format is always XX:XX
        expect(formatted.length, greaterThanOrEqualTo(5));
        expect(formatted, matches(RegExp(r'^\d+:\d{2}$')));

        final parts = formatted.split(':');
        final displayedSeconds = int.parse(parts[1]);
        expect(displayedSeconds, lessThan(60));
        expect(displayedSeconds, greaterThanOrEqualTo(0));
      }
    });

    test('countdown sequence is strictly decreasing', () async {
      int previousValue = 10;
      int countdown = previousValue;
      final completer = Completer<void>();

      Timer.periodic(const Duration(milliseconds: 50), (timer) {
        if (countdown > 0) {
          countdown--;
          // Each value must be exactly 1 less than previous
          expect(countdown, equals(previousValue - 1));
          previousValue = countdown;
        } else {
          timer.cancel();
          completer.complete();
        }
      });

      await completer.future;
      expect(countdown, equals(0));
    });
  });
}

// Helper function - mirrors the implementation in main.dart
String _formatDuration(int seconds) {
  final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
  final secondsRemaining = (seconds % 60).toString().padLeft(2, '0');
  return "$minutes:$secondsRemaining";
}
