import 'package:hive/hive.dart';

part 'water_log_model.g.dart';

@HiveType(typeId: 1)
class WaterLogModel {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final DateTime timestamp;
  
  @HiveField(2)
  final int amount; // in ml
  
  @HiveField(3)
  final String date; // YYYY-MM-DD format for easy grouping

  WaterLogModel({
    required this.id,
    required this.timestamp,
    required this.amount,
    required this.date,
  });

  factory WaterLogModel.create({
    required int amount,
    DateTime? timestamp,
  }) {
    final now = timestamp ?? DateTime.now();
    return WaterLogModel(
      id: '${now.millisecondsSinceEpoch}',
      timestamp: now,
      amount: amount,
      date: _formatDate(now),
    );
  }

  static String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'timestamp': timestamp.toIso8601String(),
      'amount': amount,
      'date': date,
    };
  }

  factory WaterLogModel.fromJson(Map<String, dynamic> json) {
    return WaterLogModel(
      id: json['id'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      amount: json['amount'] as int,
      date: json['date'] as String,
    );
  }
}
