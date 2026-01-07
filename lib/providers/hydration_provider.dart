import 'package:flutter/material.dart';
import '../models/water_log_model.dart';
import '../models/workout_session_model.dart';
import '../models/user_model.dart';
import '../services/database_service.dart';
import '../utils/constants.dart';

class HydrationProvider with ChangeNotifier {
  UserModel? _user;
  List<WaterLogModel> _todayLogs = [];
  WorkoutSessionModel? _todayWorkout;
  int _currentIntake = 0;
  int _dailyGoal = AppConstants.defaultDailyGoal;
  WorkoutIntensity _selectedIntensity = WorkoutIntensity.none;

  // Getters
  List<WaterLogModel> get todayLogs => _todayLogs;
  WorkoutSessionModel? get todayWorkout => _todayWorkout;
  int get currentIntake => _currentIntake;
  int get dailyGoal => _dailyGoal;
  WorkoutIntensity get selectedIntensity => _selectedIntensity;
  double get progress => _dailyGoal > 0 ? (_currentIntake / _dailyGoal).clamp(0.0, 1.0) : 0.0;
  int get remainingIntake => (_dailyGoal - _currentIntake).clamp(0, _dailyGoal);
  bool get goalAchieved => _currentIntake >= _dailyGoal;

  void initialize(UserModel user) {
    _user = user;
    _dailyGoal = user.baseHydrationGoal;
    loadTodayData();
  }

  void loadTodayData() {
    final today = _formatDate(DateTime.now());
    
    // Load today's water logs
    _todayLogs = DatabaseService.getWaterLogsByDate(today);
    _currentIntake = DatabaseService.getTotalIntakeForDate(today);
    
    // Load today's workout
    _todayWorkout = DatabaseService.getWorkoutSessionByDate(today);
    if (_todayWorkout != null) {
      _selectedIntensity = _todayWorkout!.intensity;
      _updateDailyGoal();
    }
    
    notifyListeners();
  }

  Future<void> logWater(int amount) async {
    final log = WaterLogModel.create(amount: amount);
    await DatabaseService.addWaterLog(log);
    
    _todayLogs.insert(0, log);
    _currentIntake += amount;
    
    // Update streak if goal achieved
    if (goalAchieved && _user != null) {
      await _updateStreak();
    }
    
    notifyListeners();
  }

  Future<void> deleteWaterLog(String id, int amount) async {
    await DatabaseService.deleteWaterLog(id);
    _todayLogs.removeWhere((log) => log.id == id);
    _currentIntake -= amount;
    notifyListeners();
  }

  Future<void> setWorkoutIntensity(WorkoutIntensity intensity) async {
    _selectedIntensity = intensity;
    
    final today = _formatDate(DateTime.now());
    final session = WorkoutSessionModel.create(intensity: intensity);
    
    await DatabaseService.saveWorkoutSession(session);
    _todayWorkout = session;
    
    _updateDailyGoal();
    notifyListeners();
  }

  void _updateDailyGoal() {
    if (_user == null) return;
    
    final baseGoal = _user!.baseHydrationGoal;
    final bonus = AppConstants.workoutHydrationBonus[_selectedIntensity] ?? 0;
    _dailyGoal = baseGoal + bonus;
  }

  Future<void> _updateStreak() async {
    if (_user == null) return;
    
    final newStreak = DatabaseService.calculateStreak();
    final updatedUser = _user!.copyWith(
      currentStreak: newStreak,
      lastHydrationDate: DateTime.now(),
    );
    
    await DatabaseService.updateUser(updatedUser);
    _user = updatedUser;
    
    // Check for new achievements
    _checkAchievements(newStreak);
  }

  void _checkAchievements(int streak) {
    if (_user == null) return;
    
    final achievements = [3, 7, 14, 30, 60, 100];
    final newAchievements = <int>[];
    
    for (final threshold in achievements) {
      if (streak >= threshold && !_user!.unlockedAchievements.contains(threshold)) {
        newAchievements.add(threshold);
      }
    }
    
    if (newAchievements.isNotEmpty) {
      final updatedUser = _user!.copyWith(
        unlockedAchievements: [..._user!.unlockedAchievements, ...newAchievements],
      );
      DatabaseService.updateUser(updatedUser);
      _user = updatedUser;
    }
  }

  Map<String, int> getWeeklyData() {
    return DatabaseService.getWeeklyIntake();
  }

  int getCurrentStreak() {
    return DatabaseService.calculateStreak();
  }

  List<int> getUnlockedAchievements() {
    return _user?.unlockedAchievements ?? [];
  }

  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }
}
