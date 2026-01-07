class AppConstants {
  // App Info
  static const String appName = 'HydroPulse';
  static const String appVersion = '1.0.0';
  
  // Hydration Defaults (in ml)
  static const int defaultDailyGoal = 2000; // 2 liters
  static const int minDailyGoal = 1000;
  static const int maxDailyGoal = 5000;
  
  // Quick Log Amounts (in ml)
  static const int smallCup = 250;
  static const int mediumCup = 500;
  static const int largeCup = 1000;
  
  // Workout Intensity Multipliers (additional ml)
  static const Map<WorkoutIntensity, int> workoutHydrationBonus = {
    WorkoutIntensity.none: 0,
    WorkoutIntensity.light: 500,
    WorkoutIntensity.moderate: 750,
    WorkoutIntensity.intense: 1000,
  };
  
  // Notification Settings
  static const int defaultReminderInterval = 2; // hours
  static const int minReminderInterval = 1;
  static const int maxReminderInterval = 6;
  
  // Notification Messages
  static const List<String> morningReminders = [
    '🌅 Good morning! Start your day with a glass of water!',
    '☀️ Rise and hydrate! Your body needs water after sleep.',
    '🌞 Morning hydration boost! Drink up!',
  ];
  
  static const List<String> workoutReminders = [
    '💪 Pre-workout hydration time! Fuel your performance.',
    '🏋️ Don\'t forget to hydrate before your workout!',
    '🔥 Get ready to crush it! Drink some water first.',
  ];
  
  static const List<String> afternoonReminders = [
    '💧 Afternoon hydration check! How\'s your water intake?',
    '⏰ Time for a water break! Stay refreshed.',
    '🌊 Keep the momentum going! Drink some water.',
  ];
  
  static const List<String> eveningReminders = [
    '🌙 Evening hydration reminder! Almost there!',
    '✨ Don\'t forget your evening water intake!',
    '🌃 Wind down with some water. You\'re doing great!',
  ];
  
  static const List<String> recoveryReminders = [
    '🔄 Post-workout recovery! Rehydrate now.',
    '💪 Great workout! Time to replenish with water.',
    '🏆 Recovery hydration is key! Drink up!',
  ];
  
  // Achievement Thresholds (days)
  static const int streak3Days = 3;
  static const int streak7Days = 7;
  static const int streak14Days = 14;
  static const int streak30Days = 30;
  static const int streak60Days = 60;
  static const int streak100Days = 100;
  
  // Achievement Names
  static const Map<int, String> achievementNames = {
    3: '🔥 3-Day Streak',
    7: '⭐ Week Warrior',
    14: '💎 Two-Week Champion',
    30: '👑 Monthly Master',
    60: '🏆 60-Day Legend',
    100: '🎯 Century Club',
  };
  
  // Local Storage Keys
  static const String keyUserId = 'user_id';
  static const String keyUserName = 'user_name';
  static const String keyUserEmail = 'user_email';
  static const String keyDailyGoal = 'daily_goal';
  static const String keyReminderEnabled = 'reminder_enabled';
  static const String keyReminderInterval = 'reminder_interval';
  static const String keyOnboardingComplete = 'onboarding_complete';
}

// Enums
enum WorkoutIntensity {
  none,
  light,
  moderate,
  intense,
}

extension WorkoutIntensityExtension on WorkoutIntensity {
  String get displayName {
    switch (this) {
      case WorkoutIntensity.none:
        return 'No Workout';
      case WorkoutIntensity.light:
        return 'Light';
      case WorkoutIntensity.moderate:
        return 'Moderate';
      case WorkoutIntensity.intense:
        return 'Intense';
    }
  }
  
  String get emoji {
    switch (this) {
      case WorkoutIntensity.none:
        return '😌';
      case WorkoutIntensity.light:
        return '🚶';
      case WorkoutIntensity.moderate:
        return '🏃';
      case WorkoutIntensity.intense:
        return '🔥';
    }
  }
}
