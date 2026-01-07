import 'package:flutter/material.dart';
import '../models/blog_article_model.dart';
import '../services/blog_service.dart';

class BlogProvider with ChangeNotifier {
  List<BlogArticle> _articles = [];
  List<BlogArticle> _filteredArticles = [];
  String _selectedWorkoutType = 'All';
  bool _isLoading = false;
  String? _errorMessage;

  List<BlogArticle> get articles => _filteredArticles;
  String get selectedWorkoutType => _selectedWorkoutType;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> loadArticles() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _articles = await BlogService.loadArticles();
      _filteredArticles = _articles;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Failed to load articles: $e';
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> filterByWorkoutType(String workoutType) async {
    _selectedWorkoutType = workoutType;
    
    if (workoutType == 'All') {
      _filteredArticles = _articles;
    } else {
      _filteredArticles = await BlogService.getArticlesByWorkoutType(workoutType);
    }
    
    notifyListeners();
  }

  Future<void> searchArticles(String query) async {
    if (query.isEmpty) {
      _filteredArticles = _articles;
    } else {
      _filteredArticles = await BlogService.searchArticles(query);
    }
    notifyListeners();
  }

  Future<List<BlogArticle>> getSuggestedArticles(String workoutType) async {
    return await BlogService.getSuggestedArticles(workoutType);
  }

  Future<BlogArticle?> getArticleById(String id) async {
    return await BlogService.getArticleById(id);
  }
}
