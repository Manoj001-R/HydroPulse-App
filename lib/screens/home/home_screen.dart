import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../providers/hydration_provider.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/progress_circle.dart';
import '../../widgets/water_log_button.dart';
import '../../widgets/workout_intensity_selector.dart';
import '../../utils/constants.dart';
import '../../utils/theme.dart';
import '../workout/workout_screen.dart';
import '../blogs/blogs_screen.dart';
import '../music/music_screen.dart';
import '../profile/profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final authProvider = context.read<AuthProvider>();
      final hydrationProvider = context.read<HydrationProvider>();
      
      if (authProvider.userModel != null) {
        hydrationProvider.initialize(authProvider.userModel!);
      }
    });
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      const _HomeTab(),
      const WorkoutScreen(),
      const BlogsScreen(),
      const MusicScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: AppTheme.primaryBlue,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.fitness_center),
            label: 'Workout',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.article),
            label: 'Blogs',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.music_note),
            label: 'Music',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class _HomeTab extends StatelessWidget {
  const _HomeTab();

  Future<void> _showCustomAmountDialog(BuildContext context) async {
    final controller = TextEditingController();
    
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Custom Amount'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Amount (ml)',
            suffixText: 'ml',
          ),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final amount = int.tryParse(controller.text);
              if (amount != null && amount > 0) {
                context.read<HydrationProvider>().logWater(amount);
                Navigator.pop(context);
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          // App Bar
          SliverAppBar(
            floating: true,
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('HydroPulse'),
                Text(
                  DateFormat('EEEE, MMM d').format(DateTime.now()),
                  style: AppTheme.bodySmall.copyWith(
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.all(16.0),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Progress Circle
                Consumer<HydrationProvider>(
                  builder: (context, provider, child) {
                    return Center(
                      child: ProgressCircle(
                        progress: provider.progress,
                        currentIntake: provider.currentIntake,
                        dailyGoal: provider.dailyGoal,
                      ),
                    );
                  },
                ),
                const SizedBox(height: 24),

                // Goal Status
                Consumer<HydrationProvider>(
                  builder: (context, provider, child) {
                    if (provider.goalAchieved) {
                      return Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppTheme.success.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.check_circle,
                              color: AppTheme.success,
                              size: 32,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Goal Achieved! 🎉',
                                    style: AppTheme.headingSmall.copyWith(
                                      color: AppTheme.success,
                                    ),
                                  ),
                                  Text(
                                    'Great job staying hydrated today!',
                                    style: AppTheme.bodyMedium.copyWith(
                                      color: AppTheme.success,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    } else {
                      return Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryBlue.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.water_drop_outlined,
                              color: AppTheme.primaryBlue,
                              size: 32,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${(provider.remainingIntake / 1000).toStringAsFixed(1)}L to go',
                                    style: AppTheme.headingSmall.copyWith(
                                      color: AppTheme.primaryBlue,
                                    ),
                                  ),
                                  Text(
                                    'Keep it up! You\'re doing great.',
                                    style: AppTheme.bodyMedium.copyWith(
                                      color: AppTheme.primaryBlue,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    }
                  },
                ),
                const SizedBox(height: 24),

                // Quick Log Buttons
                const Text(
                  'Quick Add',
                  style: AppTheme.headingSmall,
                ),
                const SizedBox(height: 12),
                Consumer<HydrationProvider>(
                  builder: (context, provider, child) {
                    return Row(
                      children: [
                        Expanded(
                          child: WaterLogButton(
                            amount: AppConstants.smallCup,
                            onPressed: () => provider.logWater(AppConstants.smallCup),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: WaterLogButton(
                            amount: AppConstants.mediumCup,
                            onPressed: () => provider.logWater(AppConstants.mediumCup),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: WaterLogButton(
                            amount: AppConstants.largeCup,
                            onPressed: () => provider.logWater(AppConstants.largeCup),
                          ),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () => _showCustomAmountDialog(context),
                  icon: const Icon(Icons.add),
                  label: const Text('Custom Amount'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
                const SizedBox(height: 24),

                // Workout Intensity Selector
                Consumer<HydrationProvider>(
                  builder: (context, provider, child) {
                    return WorkoutIntensitySelector(
                      selectedIntensity: provider.selectedIntensity,
                      onChanged: (intensity) {
                        provider.setWorkoutIntensity(intensity);
                      },
                    );
                  },
                ),
                const SizedBox(height: 24),

                // Today's Logs
                Consumer<HydrationProvider>(
                  builder: (context, provider, child) {
                    if (provider.todayLogs.isEmpty) {
                      return const SizedBox.shrink();
                    }

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Today\'s Logs',
                          style: AppTheme.headingSmall,
                        ),
                        const SizedBox(height: 12),
                        ...provider.todayLogs.map((log) {
                          return Card(
                            margin: const EdgeInsets.only(bottom: 8),
                            child: ListTile(
                              leading: const CircleAvatar(
                                backgroundColor: AppTheme.primaryBlue,
                                child: Icon(
                                  Icons.water_drop,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                              title: Text(
                                '${log.amount}ml',
                                style: AppTheme.bodyLarge.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              subtitle: Text(
                                DateFormat('h:mm a').format(log.timestamp),
                                style: AppTheme.bodySmall,
                              ),
                              trailing: IconButton(
                                icon: const Icon(Icons.delete_outline),
                                color: AppTheme.error,
                                onPressed: () {
                                  provider.deleteWaterLog(log.id, log.amount);
                                },
                              ),
                            ),
                          );
                        }),
                      ],
                    );
                  },
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
