import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import '../../models/blog_article_model.dart';
import '../../utils/theme.dart';

class BlogDetailScreen extends StatelessWidget {
  final BlogArticle article;

  const BlogDetailScreen({
    super.key,
    required this.article,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Article'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Workout Type Badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppTheme.primaryBlue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.fitness_center,
                    size: 14,
                    color: AppTheme.primaryBlue,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    article.workoutType,
                    style: const TextStyle(
                      color: AppTheme.primaryBlue,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Title
            Text(
              article.title,
              style: AppTheme.headingLarge.copyWith(fontSize: 28),
            ),
            const SizedBox(height: 8),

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
              ],
            ),
            const SizedBox(height: 24),

            // Content
            MarkdownBody(
              data: article.content,
              styleSheet: MarkdownStyleSheet(
                h1: AppTheme.headingLarge,
                h2: AppTheme.headingMedium,
                h3: AppTheme.headingSmall,
                p: AppTheme.bodyLarge,
                listBullet: AppTheme.bodyLarge,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
