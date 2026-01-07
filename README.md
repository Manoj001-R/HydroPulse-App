# HydroPulse 💧

A smart hydration tracking app for fitness enthusiasts that adapts water intake goals based on workout intensity.

## Features

✨ **Smart Hydration Goals** - Automatically adjusts daily water intake based on workout intensity  
💪 **Workout Integration** - Track your workout intensity (Light/Moderate/Intense) and get personalized hydration targets  
📊 **Progress Tracking** - Beautiful circular progress indicator and weekly statistics  
🔥 **Streak System** - Build consistency with daily streak tracking  
🏆 **Achievements** - Unlock badges for maintaining hydration streaks  
📱 **Offline-First** - All data stored locally for fast, reliable access  

## Screenshots

[Coming soon after Firebase setup]

## Tech Stack

- **Flutter** - Cross-platform mobile framework
- **Firebase Auth** - User authentication
- **Hive** - Fast local NoSQL database
- **Provider** - State management
- **FL Chart** - Beautiful charts and graphs

## Getting Started

### Prerequisites

- Flutter SDK (3.9.2 or higher)
- Android Studio / Xcode
- Firebase account

### Installation

1. Clone the repository:
```bash
git clone <your-repo-url>
cd HydroPulse
```

2. Install dependencies:
```bash
flutter pub get
```

3. Set up Firebase (see [FIREBASE_SETUP.md](FIREBASE_SETUP.md))

4. Run the app:
```bash
flutter run
```

## Project Structure

```
lib/
├── models/          # Data models (User, WaterLog, WorkoutSession)
├── providers/       # State management (Auth, Hydration)
├── screens/         # UI screens (Login, Home, Stats, Profile)
├── services/        # Business logic (Auth, Database)
├── widgets/         # Reusable UI components
└── utils/           # Constants and theme
```

## Features in Detail

### Hydration Tracking
- Quick log buttons (250ml, 500ml, 1L)
- Custom amount entry
- Real-time progress updates
- Daily goal visualization

### Workout-Aware Goals
- **No Workout**: Base goal only
- **Light**: +500ml
- **Moderate**: +750ml
- **Intense**: +1000ml

### Statistics
- Weekly intake bar chart
- Current streak display
- Achievement tracking
- Historical data

## Development

### Generate Hive Adapters
```bash
dart run build_runner build --delete-conflicting-outputs
```

### Run Tests
```bash
flutter test
```

### Code Analysis
```bash
flutter analyze
```

## Roadmap

- [x] User authentication
- [x] Hydration tracking
- [x] Workout intensity integration
- [x] Statistics and charts
- [x] Achievement system
- [ ] Push notifications
- [ ] Wearable integration
- [ ] Cloud sync (optional)

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is licensed under the MIT License.

## Acknowledgments

- Inspired by the need for workout-aware hydration tracking
- Built as a learning project for Flutter development

---

**Made with 💙 for fitness enthusiasts who care about hydration**
