import 'package:hive/hive.dart';
import '../utils/constants.dart';

part 'workout_session_model.g.dart';

@HiveType(typeId: 2)
class WorkoutSessionModel {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String date; // YYYY-MM-DD format
  
  @HiveField(2)
  final int intensityIndex; // 0: none, 1: light, 2: moderate, 3: intense
  
  @HiveField(3)
  final int additionalHydrationNeeded; // in ml

  WorkoutSessionModel({
    required this.id,
    required this.date,
    required this.intensityIndex,
    required this.additionalHydrationNeeded,
  });

  WorkoutIntensity get intensity {
    return WorkoutIntensity.values[intensityIndex];
  }

  factory WorkoutSessionModel.create({
    required WorkoutIntensity intensity,
    DateTime? date,
  }) {
    final now = date ?? DateTime.now();
    final dateStr = _formatDate(now);
    final bonus = AppConstants.workoutHydrationBonus[intensity] ?? 0;
    
    return WorkoutSessionModel(
      id: '${now.millisecondsSinceEpoch}',
      date: dateStr,
      intensityIndex: intensity.index,
      additionalHydrationNeeded: bonus,
    );
  }

  static String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'date': date,
      'intensityIndex': intensityIndex,
      'additionalHydrationNeeded': additionalHydrationNeeded,
    };
  }

  factory WorkoutSessionModel.fromJson(Map<String, dynamic> json) {
    return WorkoutSessionModel(
      id: json['id'] as String,
      date: json['date'] as String,
      intensityIndex: json['intensityIndex'] as int,
      additionalHydrationNeeded: json['additionalHydrationNeeded'] as int,
    );
  }
}
