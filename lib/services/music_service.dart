import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/music_playlist_model.dart';

class MusicService {
  static List<MusicPlaylist>? _cachedPlaylists;

  /// Load all playlists from JSON
  static Future<List<MusicPlaylist>> loadPlaylists() async {
    if (_cachedPlaylists != null) {
      return _cachedPlaylists!;
    }

    try {
      final String jsonString = await rootBundle.loadString('assets/data/playlist_data.json');
      final List<dynamic> jsonList = json.decode(jsonString);
      
      _cachedPlaylists = jsonList
          .map((json) => MusicPlaylist.fromJson(json as Map<String, dynamic>))
          .toList();
      
      return _cachedPlaylists!;
    } catch (e) {
      print('Error loading playlists: $e');
      return [];
    }
  }

  /// Get playlists filtered by workout type
  static Future<List<MusicPlaylist>> getPlaylistsByWorkoutType(String workoutType) async {
    final playlists = await loadPlaylists();
    
    if (workoutType.toLowerCase() == 'all' || workoutType.isEmpty) {
      return playlists;
    }
    
    return playlists
        .where((playlist) => playlist.workoutType.toLowerCase() == workoutType.toLowerCase())
        .toList();
  }

  /// Get a single playlist by ID
  static Future<MusicPlaylist?> getPlaylistById(String id) async {
    final playlists = await loadPlaylists();
    
    try {
      return playlists.firstWhere((playlist) => playlist.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Get suggested playlists based on workout type
  static Future<List<MusicPlaylist>> getSuggestedPlaylists(String workoutType, {int limit = 2}) async {
    final playlists = await getPlaylistsByWorkoutType(workoutType);
    
    if (playlists.length <= limit) {
      return playlists;
    }
    
    return playlists.take(limit).toList();
  }

  /// Open playlist on specified platform
  static Future<bool> openPlaylist(String url, String platform) async {
    if (url.isEmpty) {
      print('No URL provided for $platform');
      return false;
    }

    try {
      final Uri uri = Uri.parse(url);
      
      if (await canLaunchUrl(uri)) {
        await launchUrl(
          uri,
          mode: LaunchMode.externalApplication,
        );
        return true;
      } else {
        print('Could not launch $url');
        return false;
      }
    } catch (e) {
      print('Error launching URL: $e');
      return false;
    }
  }

  /// Get all unique workout types
  static Future<List<String>> getWorkoutTypes() async {
    final playlists = await loadPlaylists();
    final types = playlists.map((playlist) => playlist.workoutType).toSet().toList();
    types.sort();
    return ['All', ...types];
  }
}
