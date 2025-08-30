import 'package:flutter/material.dart';
import 'package:quiz_app/ui/OptionsListView.dart';
import 'package:quiz_app/ui/QuestionCard.dart';

class QuestionNarrowLayout extends StatelessWidget {
  final Map<String, dynamic> question;
  final int? selectedAnswer;
  final Function(int?) onAnswerSelected;
  final String correctAnswer;

  const QuestionNarrowLayout({
    required this.question,
    required this.selectedAnswer,
    required this.onAnswerSelected,
    required this.correctAnswer,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        QuestionCard(question: question),
        Expanded(
          child: OptionsListView(
            question: question,
            selectedAnswer: selectedAnswer,
            onAnswerSelected: onAnswerSelected,
            correctAnswer: correctAnswer,
          ),
        ),
      ],
    );
  }
}
