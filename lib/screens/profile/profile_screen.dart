import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../utils/theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: SafeArea(
        child: Consumer<AuthProvider>(
          builder: (context, authProvider, child) {
            final user = authProvider.userModel;
            
            if (user == null) {
              return const Center(
                child: Text('No user data available'),
              );
            }

            return ListView(
              padding: const EdgeInsets.all(16.0),
              children: [
                // Profile Header
                Center(
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundColor: AppTheme.primaryBlue,
                        child: Text(
                          user.name.isNotEmpty ? user.name[0].toUpperCase() : 'U',
                          style: const TextStyle(
                            fontSize: 40,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        user.name,
                        style: AppTheme.headingMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        user.email,
                        style: AppTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),

                // Hydration Goal
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.local_drink, color: AppTheme.primaryBlue),
                    title: const Text('Daily Hydration Goal'),
                    subtitle: Text('${(user.baseHydrationGoal / 1000).toStringAsFixed(1)}L'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      // TODO: Navigate to edit goal screen
                    },
                  ),
                ),
                const SizedBox(height: 8),

                // Current Streak
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.local_fire_department, color: AppTheme.warning),
                    title: const Text('Current Streak'),
                    subtitle: Text('${user.currentStreak} days'),
                  ),
                ),
                const SizedBox(height: 8),

                // Achievements
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.emoji_events, color: AppTheme.warning),
                    title: const Text('Achievements'),
                    subtitle: Text('${user.unlockedAchievements.length} unlocked'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      // TODO: Navigate to achievements screen
                    },
                  ),
                ),
                const SizedBox(height: 32),

                // Sign Out Button
                ElevatedButton.icon(
                  onPressed: () async {
                    final confirm = await showDialog<bool>(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('Sign Out'),
                        content: const Text('Are you sure you want to sign out?'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context, false),
                            child: const Text('Cancel'),
                          ),
                          ElevatedButton(
                            onPressed: () => Navigator.pop(context, true),
                            child: const Text('Sign Out'),
                          ),
                        ],
                      ),
                    );

                    if (confirm == true && context.mounted) {
                      await context.read<AuthProvider>().signOut();
                    }
                  },
                  icon: const Icon(Icons.logout),
                  label: const Text('Sign Out'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.error,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
