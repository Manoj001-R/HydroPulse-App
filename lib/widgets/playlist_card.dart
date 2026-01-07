import 'package:flutter/material.dart';
import '../models/music_playlist_model.dart';
import '../utils/theme.dart';

class PlaylistCard extends StatelessWidget {
  final MusicPlaylist playlist;
  final Function(String url, String platform) onPlatformTap;

  const PlaylistCard({
    super.key,
    required this.playlist,
    required this.onPlatformTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with workout type
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryBlue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    playlist.workoutType,
                    style: const TextStyle(
                      color: AppTheme.primaryBlue,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Title
            Text(
              playlist.title,
              style: AppTheme.headingSmall,
            ),
            const SizedBox(height: 8),

            // Description
            Text(
              playlist.description,
              style: AppTheme.bodyMedium,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 16),

            // Hydration Tip
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.primaryBlue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.water_drop,
                    color: AppTheme.primaryBlue,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      playlist.hydrationTip,
                      style: AppTheme.bodyMedium.copyWith(
                        color: AppTheme.primaryBlue,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Platform Buttons
            const Text(
              'Listen on:',
              style: AppTheme.bodySmall,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                if (playlist.hasSpotify)
                  _PlatformButton(
                    label: 'Spotify',
                    icon: Icons.music_note,
                    color: const Color(0xFF1DB954),
                    onTap: () => onPlatformTap(playlist.spotifyUrl!, 'Spotify'),
                  ),
                if (playlist.hasYoutube)
                  _PlatformButton(
                    label: 'YouTube',
                    icon: Icons.play_circle_outline,
                    color: const Color(0xFFFF0000),
                    onTap: () => onPlatformTap(playlist.youtubeUrl!, 'YouTube Music'),
                  ),
                if (playlist.hasAppleMusic)
                  _PlatformButton(
                    label: 'Apple Music',
                    icon: Icons.apple,
                    color: const Color(0xFFFA243C),
                    onTap: () => onPlatformTap(playlist.appleMusicUrl!, 'Apple Music'),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PlatformButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _PlatformButton({
    required this.label,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 18),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        foregroundColor: color,
        side: BorderSide(color: color),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
    );
  }
}
