import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../utils/theme.dart';

class ProgressCircle extends StatelessWidget {
  final double progress;
  final int currentIntake;
  final int dailyGoal;
  final double size;

  const ProgressCircle({
    super.key,
    required this.progress,
    required this.currentIntake,
    required this.dailyGoal,
    this.size = 200,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _ProgressCirclePainter(progress: progress),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '${(currentIntake / 1000).toStringAsFixed(1)}L',
                style: AppTheme.headingLarge.copyWith(
                  color: AppTheme.primaryBlue,
                  fontSize: 36,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'of ${(dailyGoal / 1000).toStringAsFixed(1)}L',
                style: AppTheme.bodyMedium,
              ),
              const SizedBox(height: 8),
              Text(
                '${(progress * 100).toInt()}%',
                style: AppTheme.headingSmall.copyWith(
                  color: AppTheme.primaryBlue,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProgressCirclePainter extends CustomPainter {
  final double progress;

  _ProgressCirclePainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 10;

    // Background circle
    final backgroundPaint = Paint()
      ..color = Colors.grey[200]!
      ..style = PaintingStyle.stroke
      ..strokeWidth = 20
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, backgroundPaint);

    // Progress arc
    final progressPaint = Paint()
      ..shader = const LinearGradient(
        colors: [AppTheme.primaryBlue, AppTheme.accentBlue],
      ).createShader(Rect.fromCircle(center: center, radius: radius))
      ..style = PaintingStyle.stroke
      ..strokeWidth = 20
      ..strokeCap = StrokeCap.round;

    final sweepAngle = 2 * math.pi * progress;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      sweepAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(_ProgressCirclePainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
