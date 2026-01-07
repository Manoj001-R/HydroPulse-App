import 'package:hive_flutter/hive_flutter.dart';
import '../models/user_model.dart';
import '../models/water_log_model.dart';
import '../models/workout_session_model.dart';
import '../models/reminder_settings_model.dart';

class DatabaseService {
  static const String _userBox = 'userBox';
  static const String _waterLogsBox = 'waterLogsBox';
  static const String _workoutSessionsBox = 'workoutSessionsBox';
  static const String _reminderSettingsBox = 'reminderSettingsBox';

  // Initialize Hive and register adapters
  static Future<void> initialize() async {
    await Hive.initFlutter();
    
    // Register adapters
    Hive.registerAdapter(UserModelAdapter());
    Hive.registerAdapter(WaterLogModelAdapter());
    Hive.registerAdapter(WorkoutSessionModelAdapter());
    Hive.registerAdapter(ReminderSettingsModelAdapter());
    
    // Open boxes
    await Hive.openBox<UserModel>(_userBox);
    await Hive.openBox<WaterLogModel>(_waterLogsBox);
    await Hive.openBox<WorkoutSessionModel>(_workoutSessionsBox);
    await Hive.openBox<ReminderSettingsModel>(_reminderSettingsBox);
  }

  // User Operations
  static Box<UserModel> get _users => Hive.box<UserModel>(_userBox);

  static Future<void> saveUser(UserModel user) async {
    await _users.put('current_user', user);
  }

  static UserModel? getUser() {
    return _users.get('current_user');
  }

  static Future<void> updateUser(UserModel user) async {
    await saveUser(user);
  }

  static Future<void> deleteUser() async {
    await _users.delete('current_user');
  }

  // Water Log Operations
  static Box<WaterLogModel> get _waterLogs => Hive.box<WaterLogModel>(_waterLogsBox);

  static Future<void> addWaterLog(WaterLogModel log) async {
    await _waterLogs.put(log.id, log);
  }

  static List<WaterLogModel> getWaterLogsByDate(String date) {
    return _waterLogs.values
        .where((log) => log.date == date)
        .toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
  }

  static List<WaterLogModel> getAllWaterLogs() {
    return _waterLogs.values.toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
  }

  static int getTotalIntakeForDate(String date) {
    return _waterLogs.values
        .where((log) => log.date == date)
        .fold(0, (sum, log) => sum + log.amount);
  }

  static Future<void> deleteWaterLog(String id) async {
    await _waterLogs.delete(id);
  }

  static Future<void> clearOldLogs({int daysToKeep = 90}) async {
    final cutoffDate = DateTime.now().subtract(Duration(days: daysToKeep));
    final logsToDelete = _waterLogs.values
        .where((log) => log.timestamp.isBefore(cutoffDate))
        .map((log) => log.id)
        .toList();
    
    for (final id in logsToDelete) {
      await _waterLogs.delete(id);
    }
  }

  // Workout Session Operations
  static Box<WorkoutSessionModel> get _workoutSessions => 
      Hive.box<WorkoutSessionModel>(_workoutSessionsBox);

  static Future<void> saveWorkoutSession(WorkoutSessionModel session) async {
    await _workoutSessions.put(session.date, session);
  }

  static WorkoutSessionModel? getWorkoutSessionByDate(String date) {
    return _workoutSessions.get(date);
  }

  static Future<void> deleteWorkoutSession(String date) async {
    await _workoutSessions.delete(date);
  }

  // Reminder Settings Operations
  static Box<ReminderSettingsModel> get _reminderSettings => 
      Hive.box<ReminderSettingsModel>(_reminderSettingsBox);

  static Future<void> saveReminderSettings(ReminderSettingsModel settings) async {
    await _reminderSettings.put('settings', settings);
  }

  static ReminderSettingsModel getReminderSettings() {
    return _reminderSettings.get('settings') ?? ReminderSettingsModel();
  }

  // Statistics Operations
  static Map<String, int> getWeeklyIntake() {
    final now = DateTime.now();
    final weeklyData = <String, int>{};
    
    for (int i = 6; i >= 0; i--) {
      final date = now.subtract(Duration(days: i));
      final dateStr = _formatDate(date);
      weeklyData[dateStr] = getTotalIntakeForDate(dateStr);
    }
    
    return weeklyData;
  }

  static int calculateStreak() {
    final user = getUser();
    if (user == null) return 0;
    
    final now = DateTime.now();
    final today = _formatDate(now);
    final todayIntake = getTotalIntakeForDate(today);
    
    // If no intake today, check if yesterday had intake
    if (todayIntake == 0) {
      final yesterday = _formatDate(now.subtract(const Duration(days: 1)));
      final yesterdayIntake = getTotalIntakeForDate(yesterday);
      if (yesterdayIntake == 0) return 0;
    }
    
    int streak = 0;
    for (int i = 0; i < 365; i++) {
      final date = now.subtract(Duration(days: i));
      final dateStr = _formatDate(date);
      final intake = getTotalIntakeForDate(dateStr);
      
      if (intake > 0) {
        streak++;
      } else {
        break;
      }
    }
    
    return streak;
  }

  static String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  // Clear all data
  static Future<void> clearAllData() async {
    await _users.clear();
    await _waterLogs.clear();
    await _workoutSessions.clear();
    await _reminderSettings.clear();
  }

  // Close all boxes
  static Future<void> close() async {
    await Hive.close();
  }
}
