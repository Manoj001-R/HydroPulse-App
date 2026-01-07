import 'package:flutter/material.dart';
import '../models/blog_article_model.dart';
import '../utils/theme.dart';

class BlogCard extends StatelessWidget {
  final BlogArticle article;
  final VoidCallback onTap;

  const BlogCard({
    super.key,
    required this.article,
    required this.onTap,
  });

  Color _getWorkoutTypeColor(String type) {
    switch (type.toLowerCase()) {
      case 'hiit':
        return Colors.red;
      case 'cardio':
        return Colors.orange;
      case 'yoga':
        return Colors.purple;
      case 'strength':
        return Colors.blue;
      case 'recovery':
        return Colors.green;
      default:
        return AppTheme.primaryBlue;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Workout Type Badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: _getWorkoutTypeColor(article.workoutType).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.fitness_center,
                      size: 14,
                      color: _getWorkoutTypeColor(article.workoutType),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      article.workoutType,
                      style: TextStyle(
                        color: _getWorkoutTypeColor(article.workoutType),
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // Title
              Text(
                article.title,
                style: AppTheme.headingSmall,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8),

              // Description
              Text(
                article.shortDescription,
                style: AppTheme.bodyMedium,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 12),

              // Read Time
              Row(
                children: [
                  const Icon(
                    Icons.access_time,
                    size: 16,
                    color: AppTheme.textSecondary,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${article.readTimeMinutes} min read',
                    style: AppTheme.bodySmall,
                  ),
                  const Spacer(),
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: AppTheme.primaryBlue,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
