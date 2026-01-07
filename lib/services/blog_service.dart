import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/blog_article_model.dart';

class BlogService {
  static List<BlogArticle>? _cachedArticles;

  /// Load all blog articles from JSON
  static Future<List<BlogArticle>> loadArticles() async {
    if (_cachedArticles != null) {
      return _cachedArticles!;
    }

    try {
      final String jsonString = await rootBundle.loadString('assets/data/blog_data.json');
      final List<dynamic> jsonList = json.decode(jsonString);
      
      _cachedArticles = jsonList
          .map((json) => BlogArticle.fromJson(json as Map<String, dynamic>))
          .toList();
      
      return _cachedArticles!;
    } catch (e) {
      print('Error loading blog articles: $e');
      return [];
    }
  }

  /// Get articles filtered by workout type
  static Future<List<BlogArticle>> getArticlesByWorkoutType(String workoutType) async {
    final articles = await loadArticles();
    
    if (workoutType.toLowerCase() == 'all' || workoutType.isEmpty) {
      return articles;
    }
    
    return articles
        .where((article) => article.workoutType.toLowerCase() == workoutType.toLowerCase())
        .toList();
  }

  /// Get a single article by ID
  static Future<BlogArticle?> getArticleById(String id) async {
    final articles = await loadArticles();
    
    try {
      return articles.firstWhere((article) => article.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Get suggested articles based on workout type
  static Future<List<BlogArticle>> getSuggestedArticles(String workoutType, {int limit = 3}) async {
    final articles = await getArticlesByWorkoutType(workoutType);
    
    if (articles.length <= limit) {
      return articles;
    }
    
    return articles.take(limit).toList();
  }

  /// Search articles by title or description
  static Future<List<BlogArticle>> searchArticles(String query) async {
    if (query.isEmpty) {
      return await loadArticles();
    }
    
    final articles = await loadArticles();
    final lowerQuery = query.toLowerCase();
    
    return articles.where((article) {
      return article.title.toLowerCase().contains(lowerQuery) ||
             article.shortDescription.toLowerCase().contains(lowerQuery) ||
             article.workoutType.toLowerCase().contains(lowerQuery);
    }).toList();
  }

  /// Get all unique workout types
  static Future<List<String>> getWorkoutTypes() async {
    final articles = await loadArticles();
    final types = articles.map((article) => article.workoutType).toSet().toList();
    types.sort();
    return ['All', ...types];
  }
}
