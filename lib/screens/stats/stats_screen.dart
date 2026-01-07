import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import '../../providers/hydration_provider.dart';
import '../../utils/theme.dart';
import '../../utils/constants.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Statistics'),
      ),
      body: SafeArea(
        child: Consumer<HydrationProvider>(
          builder: (context, provider, child) {
            final weeklyData = provider.getWeeklyData();
            final streak = provider.getCurrentStreak();
            final achievements = provider.getUnlockedAchievements();

            return ListView(
              padding: const EdgeInsets.all(16.0),
              children: [
                // Streak Card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.local_fire_department,
                          size: 48,
                          color: AppTheme.warning,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '$streak',
                          style: AppTheme.headingLarge.copyWith(
                            fontSize: 48,
                            color: AppTheme.warning,
                          ),
                        ),
                        Text(
                          'Day Streak',
                          style: AppTheme.bodyLarge.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Weekly Chart
                const Text(
                  'Weekly Progress',
                  style: AppTheme.headingSmall,
                ),
                const SizedBox(height: 12),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: SizedBox(
                      height: 200,
                      child: BarChart(
                        BarChartData(
                          alignment: BarChartAlignment.spaceAround,
                          maxY: 3000,
                          barTouchData: BarTouchData(enabled: false),
                          titlesData: FlTitlesData(
                            show: true,
                            bottomTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                getTitlesWidget: (value, meta) {
                                  final dates = weeklyData.keys.toList();
                                  if (value.toInt() >= 0 && value.toInt() < dates.length) {
                                    final date = DateTime.parse(dates[value.toInt()]);
                                    return Text(
                                      DateFormat('E').format(date).substring(0, 1),
                                      style: AppTheme.bodySmall,
                                    );
                                  }
                                  return const Text('');
                                },
                              ),
                            ),
                            leftTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                reservedSize: 40,
                                getTitlesWidget: (value, meta) {
                                  return Text(
                                    '${(value / 1000).toStringAsFixed(0)}L',
                                    style: AppTheme.bodySmall,
                                  );
                                },
                              ),
                            ),
                            topTitles: const AxisTitles(
                              sideTitles: SideTitles(showTitles: false),
                            ),
                            rightTitles: const AxisTitles(
                              sideTitles: SideTitles(showTitles: false),
                            ),
                          ),
                          gridData: FlGridData(
                            show: true,
                            drawVerticalLine: false,
                            horizontalInterval: 1000,
                          ),
                          borderData: FlBorderData(show: false),
                          barGroups: weeklyData.entries.toList().asMap().entries.map((entry) {
                            final index = entry.key;
                            final value = entry.value.value;
                            return BarChartGroupData(
                              x: index,
                              barRods: [
                                BarChartRodData(
                                  toY: value.toDouble(),
                                  color: AppTheme.primaryBlue,
                                  width: 20,
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(4),
                                  ),
                                ),
                              ],
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Achievements
                const Text(
                  'Achievements',
                  style: AppTheme.headingSmall,
                ),
                const SizedBox(height: 12),
                if (achievements.isEmpty)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        children: [
                          Icon(
                            Icons.emoji_events_outlined,
                            size: 48,
                            color: Colors.grey[400],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'No achievements yet',
                            style: AppTheme.bodyMedium,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Keep logging your water intake!',
                            style: AppTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  ...AppConstants.achievementNames.entries.map((entry) {
                    final threshold = entry.key;
                    final name = entry.value;
                    final isUnlocked = achievements.contains(threshold);

                    return Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        leading: Icon(
                          isUnlocked ? Icons.emoji_events : Icons.lock_outline,
                          color: isUnlocked ? AppTheme.warning : Colors.grey,
                          size: 32,
                        ),
                        title: Text(
                          name,
                          style: TextStyle(
                            color: isUnlocked ? AppTheme.textPrimary : Colors.grey,
                            fontWeight: isUnlocked ? FontWeight.bold : FontWeight.normal,
                          ),
                        ),
                        subtitle: Text(
                          isUnlocked
                              ? 'Unlocked!'
                              : 'Reach a $threshold-day streak',
                          style: TextStyle(
                            color: isUnlocked ? AppTheme.success : Colors.grey,
                          ),
                        ),
                      ),
                    );
                  }),
              ],
            );
          },
        ),
      ),
    );
  }
}
