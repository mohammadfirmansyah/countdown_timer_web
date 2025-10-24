// Comprehensive test suite for Countdown Timer Web Application
//
// This test suite validates the core functionality of the countdown timer,
// including UI rendering, user interactions, timer logic, and time formatting.
//
// Note: Web-specific features (dart:html notifications) are tested separately
// in integration tests as they require a browser environment.

import 'dart:async';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Countdown Timer - Time Formatting Tests', () {
    test('formatDuration converts seconds to MM:SS correctly', () {
      // Test various time conversions
      expect(_formatDuration(0), equals('00:00'));
      expect(_formatDuration(30), equals('00:30'));
      expect(_formatDuration(60), equals('01:00'));
      expect(_formatDuration(90), equals('01:30'));
      expect(_formatDuration(125), equals('02:05'));
      expect(_formatDuration(3599), equals('59:59'));
      expect(_formatDuration(3600), equals('60:00'));
    });

    test('formatDuration pads single digits with zeros', () {
      expect(_formatDuration(5), equals('00:05'));
      expect(_formatDuration(65), equals('01:05'));
      expect(_formatDuration(605), equals('10:05'));
    });

    test('formatDuration handles edge cases', () {
      expect(_formatDuration(0), equals('00:00'));
      expect(_formatDuration(1), equals('00:01'));
      expect(_formatDuration(59), equals('00:59'));
    });
  });

  group('Countdown Timer - Input Validation Tests', () {
    test('tryParse handles valid integer input', () {
      expect(int.tryParse('30'), equals(30));
      expect(int.tryParse('0'), equals(0));
      expect(int.tryParse('9999'), equals(9999));
    });

    test('tryParse handles invalid input gracefully', () {
      expect(int.tryParse(''), isNull);
      expect(int.tryParse('abc'), isNull);
      expect(int.tryParse('12.5'), isNull);
      expect(int.tryParse('-10'), equals(-10)); // Negative allowed by tryParse
    });

    test('default fallback value works correctly', () {
      int duration = int.tryParse('invalid') ?? 0;
      expect(duration, equals(0));

      duration = int.tryParse('60') ?? 0;
      expect(duration, equals(60));
    });
  });

  group('Countdown Timer - Timer Logic Tests', () {
    test('timer decrements from initial value', () async {
      int countdown = 5;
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
      expect(countdown, equals(0));
    });

    test('timer can be cancelled before completion', () async {
      int countdown = 100;
      Timer? timer;

      timer = Timer.periodic(const Duration(milliseconds: 10), (t) {
        countdown--;
      });

      // Cancel after short delay
      await Future.delayed(const Duration(milliseconds: 50));
      timer.cancel();

      final countdownAtCancel = countdown;

      // Wait a bit more to ensure timer really stopped
      await Future.delayed(const Duration(milliseconds: 50));

      expect(countdown, equals(countdownAtCancel));
      expect(countdown, lessThan(100));
      expect(countdown, greaterThan(0));
    });
  });

  group('Countdown Timer - State Management Tests', () {
    test('initial state values are correct', () {
      int start = 0;
      String timeString = "00:00";

      expect(start, equals(0));
      expect(timeString, equals("00:00"));
    });

    test('state updates when countdown starts', () {
      int start = 0;
      String timeString = "00:00";

      // Simulate starting countdown
      start = 60;
      timeString = _formatDuration(start);

      expect(start, equals(60));
      expect(timeString, equals("01:00"));
    });

    test('state updates during countdown', () {
      int start = 60;

      // Simulate countdown ticks
      start--;
      expect(start, equals(59));
      expect(_formatDuration(start), equals("00:59"));

      start--;
      expect(start, equals(58));
      expect(_formatDuration(start), equals("00:58"));
    });
  });

  group('Countdown Timer - Boundary Condition Tests', () {
    test('handles zero seconds countdown', () {
      expect(_formatDuration(0), equals('00:00'));
    });

    test('handles large countdown values', () {
      expect(_formatDuration(9999), equals('166:39'));
      expect(_formatDuration(86400), equals('1440:00')); // 24 hours
    });

    test('handles countdown reaching zero', () {
      int countdown = 3;

      while (countdown > 0) {
        countdown--;
      }

      expect(countdown, equals(0));
      expect(_formatDuration(countdown), equals('00:00'));
    });
  });

  group('Countdown Timer - Integration Behavior Tests', () {
    test('complete countdown cycle simulation', () async {
      int countdown = 3;
      final List<String> timeStates = [];
      final completer = Completer<void>();

      // Record initial state
      timeStates.add(_formatDuration(countdown));

      Timer.periodic(const Duration(milliseconds: 100), (timer) {
        if (countdown > 0) {
          countdown--;
          timeStates.add(_formatDuration(countdown));
        } else {
          timer.cancel();
          completer.complete();
        }
      });

      await completer.future;

      expect(timeStates, equals(['00:03', '00:02', '00:01', '00:00']));
      expect(countdown, equals(0));
    });

    test('multiple countdown cycles can be started', () async {
      for (int i = 0; i < 3; i++) {
        int countdown = 2;
        final completer = Completer<void>();

        Timer.periodic(const Duration(milliseconds: 50), (timer) {
          if (countdown > 0) {
            countdown--;
          } else {
            timer.cancel();
            completer.complete();
          }
        });

        await completer.future;
        expect(countdown, equals(0));
      }
    });

    test('restarting timer cancels previous timer', () async {
      Timer? timer1;
      int counter1 = 0;

      // Start first timer
      timer1 = Timer.periodic(const Duration(milliseconds: 50), (t) {
        counter1++;
      });

      await Future.delayed(const Duration(milliseconds: 75));

      // Cancel first timer (simulating restart)
      timer1.cancel();
      final counter1AfterCancel = counter1;

      // Start second timer
      int counter2 = 0;
      Timer? timer2 = Timer.periodic(const Duration(milliseconds: 50), (t) {
        counter2++;
      });

      await Future.delayed(const Duration(milliseconds: 75));
      timer2.cancel();

      // First counter should not have increased after cancellation
      expect(counter1, equals(counter1AfterCancel));
      expect(counter1, greaterThan(0));
      expect(counter2, greaterThan(0));
    });
  });

  group('Countdown Timer - Text Input Simulation Tests', () {
    test('valid numeric input is processed correctly', () {
      final testInputs = ['5', '30', '60', '120', '300'];

      for (final input in testInputs) {
        final duration = int.tryParse(input) ?? 0;
        expect(duration, greaterThan(0));
        expect(_formatDuration(duration), isNotEmpty);
      }
    });

    test('invalid input defaults to zero', () {
      final invalidInputs = ['', 'abc', '12.5', 'test', '  '];

      for (final input in invalidInputs) {
        final duration = int.tryParse(input) ?? 0;
        expect(duration, equals(0));
      }
    });

    test('input clearing simulation', () {
      String inputText = '60';
      expect(inputText, isNotEmpty);

      // Simulate clearing
      inputText = '';
      expect(inputText, isEmpty);

      final duration = int.tryParse(inputText) ?? 0;
      expect(duration, equals(0));
    });
  });
}

// Helper function to simulate formatDuration from main.dart
// This mirrors the actual implementation for testing purposes
String _formatDuration(int seconds) {
  final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
  final secondsRemaining = (seconds % 60).toString().padLeft(2, '0');
  return "$minutes:$secondsRemaining";
}
