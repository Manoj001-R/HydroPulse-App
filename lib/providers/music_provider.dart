import 'package:flutter/material.dart';
import '../models/music_playlist_model.dart';
import '../services/music_service.dart';

class MusicProvider with ChangeNotifier {
  List<MusicPlaylist> _playlists = [];
  List<MusicPlaylist> _filteredPlaylists = [];
  String _selectedWorkoutType = 'All';
  bool _isLoading = false;
  String? _errorMessage;

  List<MusicPlaylist> get playlists => _filteredPlaylists;
  String get selectedWorkoutType => _selectedWorkoutType;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> loadPlaylists() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _playlists = await MusicService.loadPlaylists();
      _filteredPlaylists = _playlists;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Failed to load playlists: $e';
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> filterByWorkoutType(String workoutType) async {
    _selectedWorkoutType = workoutType;
    
    if (workoutType == 'All') {
      _filteredPlaylists = _playlists;
    } else {
      _filteredPlaylists = await MusicService.getPlaylistsByWorkoutType(workoutType);
    }
    
    notifyListeners();
  }

  Future<List<MusicPlaylist>> getSuggestedPlaylists(String workoutType) async {
    return await MusicService.getSuggestedPlaylists(workoutType);
  }

  Future<bool> openPlaylist(String url, String platform) async {
    return await MusicService.openPlaylist(url, platform);
  }
}
