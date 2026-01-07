class BlogArticle {
  final String id;
  final String title;
  final String shortDescription;
  final String workoutType; // HIIT, Cardio, Yoga, Strength, Recovery, General
  final int readTimeMinutes;
  final String content;
  final String imageUrl;
  final DateTime publishedDate;

  BlogArticle({
    required this.id,
    required this.title,
    required this.shortDescription,
    required this.workoutType,
    required this.readTimeMinutes,
    required this.content,
    required this.imageUrl,
    required this.publishedDate,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'shortDescription': shortDescription,
      'workoutType': workoutType,
      'readTimeMinutes': readTimeMinutes,
      'content': content,
      'imageUrl': imageUrl,
      'publishedDate': publishedDate.toIso8601String(),
    };
  }

  factory BlogArticle.fromJson(Map<String, dynamic> json) {
    return BlogArticle(
      id: json['id'] as String,
      title: json['title'] as String,
      shortDescription: json['shortDescription'] as String,
      workoutType: json['workoutType'] as String,
      readTimeMinutes: json['readTimeMinutes'] as int,
      content: json['content'] as String,
      imageUrl: json['imageUrl'] as String? ?? '',
      publishedDate: json['publishedDate'] != null
          ? DateTime.parse(json['publishedDate'] as String)
          : DateTime.now(),
    );
  }
}
