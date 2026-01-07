import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/hydration_provider.dart';
import '../../utils/constants.dart';
import '../../utils/theme.dart';
import '../../models/workout_session_model.dart';

class WorkoutScreen extends StatefulWidget {
  const WorkoutScreen({super.key});

  @override
  State<WorkoutScreen> createState() => _WorkoutScreenState();
}

class _WorkoutScreenState extends State<WorkoutScreen> {
  bool _isWorkoutActive = false;
  Duration _elapsedTime = Duration.zero;
  Timer? _timer;
  WorkoutIntensity _selectedIntensity = WorkoutIntensity.moderate;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startWorkout() {
    setState(() {
      _isWorkoutActive = true;
      _elapsedTime = Duration.zero;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _elapsedTime = Duration(seconds: _elapsedTime.inSeconds + 1);
      });
    });
  }

  void _endWorkout() {
    _timer?.cancel();
    
    // Save workout session
    context.read<HydrationProvider>().setWorkoutIntensity(_selectedIntensity);
    
    setState(() {
      _isWorkoutActive = false;
      _elapsedTime = Duration.zero;
    });

    // Show completion dialog
    _showWorkoutCompleteDialog();
  }

  void _showWorkoutCompleteDialog() {
    final bonus = AppConstants.workoutHydrationBonus[_selectedIntensity] ?? 0;
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('🎉 Workout Complete!'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Great job! Your daily hydration goal has been adjusted.'),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.primaryBlue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.water_drop, color: AppTheme.primaryBlue),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '+${bonus}ml added to your daily goal',
                      style: const TextStyle(
                        color: AppTheme.primaryBlue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              '💧 Don\'t forget to hydrate!',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Got it!'),
          ),
        ],
      ),
    );
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final hours = twoDigits(duration.inHours);
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return '$hours:$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Workout Tracker'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Timer Display
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _isWorkoutActive ? 'Workout in Progress' : 'Ready to Start',
                        style: AppTheme.headingMedium,
                      ),
                      const SizedBox(height: 32),
                      Container(
                        width: 250,
                        height: 250,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: _isWorkoutActive
                              ? AppTheme.primaryGradient
                              : LinearGradient(
                                  colors: [Colors.grey[300]!, Colors.grey[400]!],
                                ),
                          boxShadow: [
                            BoxShadow(
                              color: _isWorkoutActive
                                  ? AppTheme.primaryBlue.withOpacity(0.3)
                                  : Colors.grey.withOpacity(0.3),
                              blurRadius: 20,
                              spreadRadius: 5,
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            _formatDuration(_elapsedTime),
                            style: const TextStyle(
                              fontSize: 48,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 48),
                      
                      // Intensity Selector (only when not active)
                      if (!_isWorkoutActive) ...[
                        const Text(
                          'Select Workout Intensity',
                          style: AppTheme.headingSmall,
                        ),
                        const SizedBox(height: 16),
                        Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          alignment: WrapAlignment.center,
                          children: WorkoutIntensity.values
                              .where((i) => i != WorkoutIntensity.none)
                              .map((intensity) {
                            final isSelected = _selectedIntensity == intensity;
                            return ChoiceChip(
                              label: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(intensity.emoji),
                                  const SizedBox(width: 4),
                                  Text(intensity.displayName),
                                ],
                              ),
                              selected: isSelected,
                              onSelected: (selected) {
                                setState(() {
                                  _selectedIntensity = intensity;
                                });
                              },
                              selectedColor: AppTheme.primaryBlue.withOpacity(0.2),
                              backgroundColor: Colors.grey[100],
                              labelStyle: TextStyle(
                                color: isSelected ? AppTheme.primaryBlue : AppTheme.textSecondary,
                                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppTheme.primaryBlue.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            '+${AppConstants.workoutHydrationBonus[_selectedIntensity]}ml will be added to your daily goal',
                            style: const TextStyle(
                              color: AppTheme.primaryBlue,
                              fontWeight: FontWeight.w600,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),

              // Action Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isWorkoutActive ? _endWorkout : _startWorkout,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _isWorkoutActive ? AppTheme.error : AppTheme.primaryBlue,
                    padding: const EdgeInsets.symmetric(vertical: 20),
                  ),
                  child: Text(
                    _isWorkoutActive ? 'End Workout' : 'Start Workout',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              // Hydration Reminder
              if (_isWorkoutActive) ...[
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppTheme.warning.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppTheme.warning.withOpacity(0.3)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.water_drop, color: AppTheme.warning),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Remember to hydrate during your workout!',
                          style: TextStyle(
                            color: Colors.orange[900],
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
