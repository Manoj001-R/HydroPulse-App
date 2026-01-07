import 'package:hive/hive.dart';

part 'reminder_settings_model.g.dart';

@HiveType(typeId: 3)
class ReminderSettingsModel {
  @HiveField(0)
  final bool enabled;
  
  @HiveField(1)
  final int intervalHours;
  
  @HiveField(2)
  final int startHour; // 24-hour format
  
  @HiveField(3)
  final int endHour; // 24-hour format

  ReminderSettingsModel({
    this.enabled = true,
    this.intervalHours = 2,
    this.startHour = 7,
    this.endHour = 22,
  });

  ReminderSettingsModel copyWith({
    bool? enabled,
    int? intervalHours,
    int? startHour,
    int? endHour,
  }) {
    return ReminderSettingsModel(
      enabled: enabled ?? this.enabled,
      intervalHours: intervalHours ?? this.intervalHours,
      startHour: startHour ?? this.startHour,
      endHour: endHour ?? this.endHour,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'enabled': enabled,
      'intervalHours': intervalHours,
      'startHour': startHour,
      'endHour': endHour,
    };
  }

  factory ReminderSettingsModel.fromJson(Map<String, dynamic> json) {
    return ReminderSettingsModel(
      enabled: json['enabled'] as bool? ?? true,
      intervalHours: json['intervalHours'] as int? ?? 2,
      startHour: json['startHour'] as int? ?? 7,
      endHour: json['endHour'] as int? ?? 22,
    );
  }
}
