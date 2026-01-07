import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/music_provider.dart';
import '../../widgets/playlist_card.dart';
import '../../utils/theme.dart';

class MusicScreen extends StatefulWidget {
  const MusicScreen({super.key});

  @override
  State<MusicScreen> createState() => _MusicScreenState();
}

class _MusicScreenState extends State<MusicScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MusicProvider>().loadPlaylists();
    });
  }

  Future<void> _handlePlatformTap(String url, String platform) async {
    final provider = context.read<MusicProvider>();
    final success = await provider.openPlaylist(url, platform);

    if (!success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Could not open $platform'),
          backgroundColor: AppTheme.error,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Workout Music'),
      ),
      body: Consumer<MusicProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.errorMessage != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 48, color: AppTheme.error),
                  const SizedBox(height: 16),
                  Text(provider.errorMessage!),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => provider.loadPlaylists(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (provider.playlists.isEmpty) {
            return const Center(
              child: Text('No playlists found'),
            );
          }

          return Column(
            children: [
              // Filter Chips
              SizedBox(
                height: 50,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: ['All', 'HIIT', 'Cardio', 'Yoga', 'Strength', 'Recovery'].length,
                  itemBuilder: (context, index) {
                    final types = ['All', 'HIIT', 'Cardio', 'Yoga', 'Strength', 'Recovery'];
                    final type = types[index];
                    final isSelected = provider.selectedWorkoutType == type;

                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        label: Text(type),
                        selected: isSelected,
                        onSelected: (selected) {
                          provider.filterByWorkoutType(type);
                        },
                        selectedColor: AppTheme.primaryBlue.withOpacity(0.2),
                        checkmarkColor: AppTheme.primaryBlue,
                      ),
                    );
                  },
                ),
              ),

              // Playlists List
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: provider.playlists.length,
                  itemBuilder: (context, index) {
                    final playlist = provider.playlists[index];
                    return PlaylistCard(
                      playlist: playlist,
                      onPlatformTap: _handlePlatformTap,
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
