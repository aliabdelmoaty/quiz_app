import 'package:flutter/material.dart';
import 'package:quiz_app/theme/app_theme.dart';

class QuestionCard extends StatelessWidget {
  final Map<String, dynamic> question;

  const QuestionCard({
    required this.question,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: Card(
        margin: const EdgeInsets.all(AppTheme.defaultPadding),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppTheme.cardBorderRadius),
              color: Theme.of(context).primaryColor.withOpacity(0.1)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                question['question'],
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(height: 1.5, color: AppTheme.textPrimaryColor),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
