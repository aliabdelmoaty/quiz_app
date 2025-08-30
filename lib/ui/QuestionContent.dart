import 'package:flutter/material.dart';
import 'package:quiz_app/ui/QuestionNarrowLayout.dart';
import 'package:quiz_app/ui/QuestionWideLayout.dart';
import 'package:quiz_app/theme/app_theme.dart';

class QuestionContent extends StatelessWidget {
  final BoxConstraints constraints;
  final Map<String, dynamic> question;
  final int? selectedAnswer;
  final Function(int?) onAnswerSelected;
  final String correctAnswer;

  const QuestionContent({
    required this.constraints,
    required this.question,
    required this.selectedAnswer,
    required this.onAnswerSelected,
    required this.correctAnswer,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isWideScreen = screenWidth > AppTheme.tabletBreakpoint;
    final padding = AppTheme.getResponsivePadding(screenWidth);

    return Padding(
      padding: EdgeInsets.all(padding),
      child: isWideScreen
          ? QuestionWideLayout(
              question: question,
              selectedAnswer: selectedAnswer,
              onAnswerSelected: onAnswerSelected,
              correctAnswer: question['answer'],
            )
          : QuestionNarrowLayout(
              question: question,
              selectedAnswer: selectedAnswer,
              onAnswerSelected: onAnswerSelected,
              correctAnswer: question['answer'],
            ),
    );
  }
}
