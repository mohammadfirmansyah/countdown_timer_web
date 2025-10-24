// Import dart:async for Timer functionality and asynchronous operations
import 'dart:async';

// Import dart:html for browser-specific features like web notifications
// The 'as html' prefix prevents naming conflicts with Flutter widgets
import 'dart:html' as html;

// Import Flutter's material design library for UI components
import 'package:flutter/material.dart';

/// Application entry point
/// This function initializes and runs the Flutter application
void main() {
  runApp(const MyApp());
}

/// Root widget of the application
/// StatelessWidget is used because this widget doesn't need to manage state
/// It simply defines the overall structure and theme of the app
class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Application title shown in browser tab and task switcher
      title: 'Countdown Timer with Web Notifications',

      // Theme configuration for consistent color scheme throughout the app
      theme: ThemeData(primarySwatch: Colors.blue),

      // The initial screen displayed when the app starts
      home: const CountdownTimerPage(),
    );
  }
}

/// Main countdown timer page widget
/// StatefulWidget is required because this page needs to update the UI
/// in response to timer changes and user input
class CountdownTimerPage extends StatefulWidget {
  const CountdownTimerPage({Key? key}) : super(key: key);

  @override
  _CountdownTimerPageState createState() => _CountdownTimerPageState();
}

/// State class that manages the countdown timer logic and UI updates
class _CountdownTimerPageState extends State<CountdownTimerPage> {
  // Timer object that triggers updates every second
  // The '?' indicates this is nullable and may be null when not running
  Timer? _timer;

  // Remaining time in seconds
  int _start = 0;

  // Formatted time string displayed to user (MM:SS format)
  String _timeString = "00:00";

  // Controller to capture and manage user input from the text field
  final TextEditingController _controller = TextEditingController();

  /// Cleanup method called when the widget is removed from the widget tree
  /// This prevents memory leaks by canceling the timer if it's still running
  @override
  void dispose() {
    _timer?.cancel(); // The '?' safely handles null values
    super.dispose();
  }

  /// Core countdown logic that updates the timer every second
  /// @param duration The total countdown time in seconds
  void startCountdown(int duration) {
    // Update state to initialize countdown values
    setState(() {
      _start = duration;
      _timeString = formatDuration(duration);
    });

    // Cancel any existing timer to prevent multiple timers running
    _timer?.cancel();

    // Create a periodic timer that fires every second
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_start > 0) {
        // Decrement timer and update UI
        setState(() {
          _start--;
          _timeString = formatDuration(_start);
        });
      } else {
        // Timer finished: stop the timer and show notification
        _timer?.cancel();
        showNotification();
      }
    });
  }

  /// Converts seconds into a readable MM:SS format
  /// @param seconds Total seconds to format
  /// @return Formatted string like "05:30" for 5 minutes 30 seconds
  String formatDuration(int seconds) {
    // Integer division (~/) to get minutes, then pad to 2 digits
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');

    // Modulo (%) to get remaining seconds, then pad to 2 digits
    final secondsRemaining = (seconds % 60).toString().padLeft(2, '0');

    return "$minutes:$secondsRemaining";
  }

  /// Handler for the start button
  /// Reads user input, starts the countdown, and clears the text field
  void setCountdown() {
    // Parse input as integer, default to 0 if invalid
    // The '??' operator provides a fallback value
    int duration = int.tryParse(_controller.text) ?? 0;

    startCountdown(duration);

    // Clear the input field for better user experience
    _controller.clear();
  }

  /// Lifecycle method called once when the widget is first created
  /// Used here to request notification permissions at app startup
  @override
  void initState() {
    super.initState();
    // Request permission early so notifications work when timer finishes
    requestNotificationPermission();
  }

  /// Requests permission from the user to display browser notifications
  /// This is required by modern browsers for security and privacy reasons
  void requestNotificationPermission() {
    // Check if the browser supports the Notification API
    if (html.Notification.supported) {
      // Asynchronously request permission (returns 'granted' or 'denied')
      html.Notification.requestPermission().then((permission) {
        if (permission != 'granted') {
          print('Notification permission denied.');
        }
      });
    } else {
      print('This browser does not support notifications.');
    }
  }

  /// Displays a browser notification when the countdown completes
  /// The notification appears even if the browser tab is in the background
  void showNotification() {
    if (html.Notification.supported) {
      print('Showing notification...');

      // Create a new notification with title and body text
      html.Notification(
        'Countdown Finished!',
        body: 'Your set countdown has ended.',
      );
    } else {
      print('This browser does not support notifications.');
    }
  }

  /// Builds the user interface for the countdown timer page
  /// This method is called whenever setState() is called
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Top app bar with title
      appBar: AppBar(title: Text('Countdown Timer')),

      // Main content area centered on the screen
      body: Center(
        child: Column(
          // Center all children vertically
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Instruction text for the user
            Text(
              'Set your countdown in seconds:',
              style: TextStyle(fontSize: 20),
            ),

            // Input field with padding for better spacing
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                controller: _controller,
                // Show numeric keyboard on mobile devices
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Seconds',
                ),
              ),
            ),

            // Button to trigger countdown start
            ElevatedButton(
              onPressed: setCountdown,
              child: Text('Start Countdown'),
            ),

            // Vertical spacing between button and timer display
            SizedBox(height: 20),

            // Large text showing remaining time in MM:SS format
            Text('Time left: $_timeString', style: TextStyle(fontSize: 36)),
          ],
        ),
      ),
    );
  }
}
