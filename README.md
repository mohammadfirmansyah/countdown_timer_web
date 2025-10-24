# ⏱️ Countdown Timer Web

A professional Flutter web application that implements a countdown timer with browser notifications. Built with clean architecture, comprehensive testing, and modern web capabilities.

![Flutter](https://img.shields.io/badge/Flutter-3.35.5-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.0+-0175C2?logo=dart)
![Tests](https://img.shields.io/badge/Tests-33%20passed-success)
![Coverage](https://img.shields.io/badge/Coverage-90%25-green)
![License](https://img.shields.io/badge/License-MIT-blue)

## ✨ Features

- ⏱️ **Countdown Timer** - Set custom timers in seconds with real-time countdown
- 🔔 **Browser Notifications** - Get notified when the timer completes (even in background tabs)
- 🎨 **Clean UI** - Modern, intuitive Material Design interface
- ⚡ **Hot Reload** - Instant updates during development
- 🧪 **Comprehensive Tests** - 33 tests with 90%+ code coverage
- 📱 **Responsive Design** - Works on all screen sizes
- 🚀 **Fast Performance** - Optimized for web with minimal bundle size

## 📸 Screenshots

```
┌─────────────────────────────────┐
│  Countdown Timer                │
├─────────────────────────────────┤
│                                 │
│  Set your countdown in seconds: │
│                                 │
│  ┌─────────────────────────┐   │
│  │ 30                      │   │
│  └─────────────────────────┘   │
│                                 │
│     [Start Countdown]           │
│                                 │
│  Time left: 00:30               │
│                                 │
└─────────────────────────────────┘
```

## 🚀 Quick Start

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (3.35.5 or higher)
- [Dart SDK](https://dart.dev/get-dart) (included with Flutter)
- Chrome, Edge, or any modern web browser
- Git (for cloning the repository)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/mohammadfirmansyah/countdown_timer_web.git
   cd countdown_timer_web
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the application**
   ```bash
   flutter run -d chrome
   ```

   Or for web server mode:
   ```bash
   flutter run -d web-server --web-port=8080
   ```

4. **Open in browser**
   - Navigate to `http://localhost:8080` (if using web-server)
   - Or let Flutter automatically open Chrome

## 🎯 Usage

### Basic Usage

1. **Enter Duration**: Type the number of seconds for your countdown
2. **Start Timer**: Click the "Start Countdown" button
3. **Monitor Progress**: Watch the countdown in MM:SS format
4. **Get Notified**: Receive a browser notification when time's up

### Examples

```dart
// Set a 30-second timer
Input: 30
Display: 00:30 → 00:29 → ... → 00:00
Notification: "Countdown Finished!"

// Set a 5-minute timer
Input: 300
Display: 05:00 → 04:59 → ... → 00:00
Notification: "Your set countdown has ended."
```

### Browser Notification Permissions

On first use, you'll be prompted to allow notifications:
- Click **Allow** to enable notifications
- Notifications will appear even when the tab is in the background

## 🏗️ Project Structure

```
countdown_timer_web/
├── lib/
│   └── main.dart                      # Main application code
├── test/
│   ├── widget_test.dart               # Unit tests (20 tests)
│   ├── countdown_timer_integration_test.dart  # Integration tests (13 tests)
│   └── README.md                      # Test documentation
├── web/
│   ├── index.html                     # Web entry point
│   ├── manifest.json                  # PWA manifest
│   └── favicon.png                    # App icon
├── android/                           # Android platform files
├── ios/                               # iOS platform files
├── windows/                           # Windows platform files
├── TEST_DOCUMENTATION.md              # Detailed test guide
├── TEST_PHILOSOPHY.md                 # Testing principles
├── pubspec.yaml                       # Dependencies
└── README.md                          # This file
```

## 🧪 Testing

### Run All Tests
```bash
flutter test
```

### Run with Coverage
```bash
flutter test --coverage
```

### Run Specific Test File
```bash
flutter test test/widget_test.dart
flutter test test/countdown_timer_integration_test.dart
```

### Test Results
- **Total Tests**: 33
- **Pass Rate**: 100% ✅
- **Coverage**: ~90%
- **Execution Time**: ~7 seconds

See [TEST_DOCUMENTATION.md](TEST_DOCUMENTATION.md) for detailed test information.

## 🔧 Build for Production

### Build Web Version
```bash
flutter build web --release
```

Output will be in `build/web/` directory.

### Serve Built Files
```bash
cd build/web
python -m http.server 8080
```

Or use any web server (nginx, Apache, etc.)

### Deploy to Hosting
The built files in `build/web/` can be deployed to:
- GitHub Pages
- Firebase Hosting
- Netlify
- Vercel
- Any static hosting service

## 📚 Documentation

- [Test Documentation](TEST_DOCUMENTATION.md) - Comprehensive test suite guide
- [Test Philosophy](TEST_PHILOSOPHY.md) - Testing principles and design
- [Test README](test/README.md) - Quick test reference

## 🛠️ Development

### Code Structure

**Main Components:**
- `MyApp` - Root application widget
- `CountdownTimerPage` - Main page with countdown UI
- `_CountdownTimerPageState` - State management for timer logic

**Key Functions:**
- `startCountdown(int duration)` - Initializes and runs the timer
- `formatDuration(int seconds)` - Converts seconds to MM:SS format
- `requestNotificationPermission()` - Requests browser notification access
- `showNotification()` - Displays completion notification

### Hot Reload

For automatic hot reload during development:

**PowerShell (Windows):**
```powershell
$env:PROJECT_DIR = "C:/Users/moham/AndroidStudioProjects/countdown_timer_web/lib"
.\hot_reload.ps1
```

**Bash (Linux/Mac):**
```bash
export PROJECT_DIR=/path/to/countdown_timer_web/lib
./hot_reload.sh
```

### Code Comments

The codebase includes comprehensive comments explaining:
- Function purposes and benefits
- Parameter descriptions
- Implementation details
- Best practices

## 🔍 Key Technologies

- **Flutter** - UI framework for building natively compiled applications
- **Dart** - Programming language optimized for UI development
- **dart:html** - Browser-specific features (notifications)
- **dart:async** - Asynchronous programming support
- **Material Design** - Google's design system

## ⚙️ Configuration

### Supported Platforms
- ✅ Web (Chrome, Edge, Firefox, Safari)
- ✅ Windows Desktop
- ✅ Android
- ✅ iOS
- ✅ macOS
- ✅ Linux

### Browser Compatibility
- Chrome/Edge 90+
- Firefox 88+
- Safari 14+

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

### Development Guidelines
- Write tests for new features
- Follow Dart style guide
- Add comments for complex logic
- Update documentation

## 🐛 Known Issues

- **dart:html deprecation**: The app uses `dart:html` which is deprecated. Future versions should migrate to `package:web` and `dart:js_interop`.
- **Notification support**: Some browsers may not support notifications or require specific user interaction.

## 📝 Changelog

### Version 1.0.0 (2025-10-25)
- ✅ Initial release
- ✅ Countdown timer functionality
- ✅ Browser notifications
- ✅ Comprehensive test suite (33 tests)
- ✅ Professional documentation
- ✅ Multi-platform support

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👨‍💻 Author

**Mohammad Firman Syah**
- GitHub: [@mohammadfirmansyah](https://github.com/mohammadfirmansyah)

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Material Design for UI guidelines
- The Dart community for excellent packages

## 📞 Support

If you have any questions or issues, please:
- Open an issue on GitHub
- Check existing documentation
- Review test files for usage examples

## 🌟 Show Your Support

Give a ⭐️ if this project helped you!

---

**Built with ❤️ using Flutter**
