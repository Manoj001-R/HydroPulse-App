class MusicPlaylist {
  final String id;
  final String title;
  final String description;
  final String workoutType; // HIIT, Cardio, Yoga, Strength, Recovery
  final String? spotifyUrl;
  final String? youtubeUrl;
  final String? appleMusicUrl;
  final String hydrationTip;
  final String imageUrl;

  MusicPlaylist({
    required this.id,
    required this.title,
    required this.description,
    required this.workoutType,
    this.spotifyUrl,
    this.youtubeUrl,
    this.appleMusicUrl,
    required this.hydrationTip,
    required this.imageUrl,
  });

  bool get hasSpotify => spotifyUrl != null && spotifyUrl!.isNotEmpty;
  bool get hasYoutube => youtubeUrl != null && youtubeUrl!.isNotEmpty;
  bool get hasAppleMusic => appleMusicUrl != null && appleMusicUrl!.isNotEmpty;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'workoutType': workoutType,
      'spotifyUrl': spotifyUrl,
      'youtubeUrl': youtubeUrl,
      'appleMusicUrl': appleMusicUrl,
      'hydrationTip': hydrationTip,
      'imageUrl': imageUrl,
    };
  }

  factory MusicPlaylist.fromJson(Map<String, dynamic> json) {
    return MusicPlaylist(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      workoutType: json['workoutType'] as String,
      spotifyUrl: json['spotifyUrl'] as String?,
      youtubeUrl: json['youtubeUrl'] as String?,
      appleMusicUrl: json['appleMusicUrl'] as String?,
      hydrationTip: json['hydrationTip'] as String,
      imageUrl: json['imageUrl'] as String? ?? '',
    );
  }
}
