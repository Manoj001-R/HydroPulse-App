import 'package:hive/hive.dart';

part 'user_model.g.dart';

@HiveType(typeId: 0)
class UserModel {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String name;
  
  @HiveField(2)
  final String email;
  
  @HiveField(3)
  final int baseHydrationGoal; // in ml
  
  @HiveField(4)
  final int currentStreak;
  
  @HiveField(5)
  final DateTime? lastHydrationDate;
  
  @HiveField(6)
  final List<int> unlockedAchievements;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.baseHydrationGoal,
    this.currentStreak = 0,
    this.lastHydrationDate,
    this.unlockedAchievements = const [],
  });

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    int? baseHydrationGoal,
    int? currentStreak,
    DateTime? lastHydrationDate,
    List<int>? unlockedAchievements,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      baseHydrationGoal: baseHydrationGoal ?? this.baseHydrationGoal,
      currentStreak: currentStreak ?? this.currentStreak,
      lastHydrationDate: lastHydrationDate ?? this.lastHydrationDate,
      unlockedAchievements: unlockedAchievements ?? this.unlockedAchievements,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'baseHydrationGoal': baseHydrationGoal,
      'currentStreak': currentStreak,
      'lastHydrationDate': lastHydrationDate?.toIso8601String(),
      'unlockedAchievements': unlockedAchievements,
    };
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      baseHydrationGoal: json['baseHydrationGoal'] as int,
      currentStreak: json['currentStreak'] as int? ?? 0,
      lastHydrationDate: json['lastHydrationDate'] != null
          ? DateTime.parse(json['lastHydrationDate'] as String)
          : null,
      unlockedAchievements: (json['unlockedAchievements'] as List<dynamic>?)
              ?.map((e) => e as int)
              .toList() ??
          [],
    );
  }
}
