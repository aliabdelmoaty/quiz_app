import 'package:flutter/material.dart';
import 'package:quiz_app/ui/OptionsListView.dart';
import 'package:quiz_app/ui/QuestionCard.dart';

class QuestionWideLayout extends StatelessWidget {
  final Map<String, dynamic> question;
  final int? selectedAnswer;
  final Function(int?) onAnswerSelected;
  final String correctAnswer;

  const QuestionWideLayout({
    required this.question,
    required this.selectedAnswer,
    required this.onAnswerSelected,
    required this.correctAnswer,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: QuestionCard(question: question),
        ),
        Expanded(
          flex: 3,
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
