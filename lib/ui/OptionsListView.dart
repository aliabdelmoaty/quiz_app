import 'package:flutter/material.dart';
import 'package:quiz_app/theme/app_theme.dart';

class OptionsListView extends StatelessWidget {
  final Map<String, dynamic> question;
  final int? selectedAnswer;
  final Function(int?) onAnswerSelected;
  final String correctAnswer;

  const OptionsListView({
    required this.question,
    required this.selectedAnswer,
    required this.onAnswerSelected,
    required this.correctAnswer,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final screenWidth = constraints.maxWidth;
        final padding = AppTheme.getResponsivePadding(screenWidth);
        final fontSize = AppTheme.getResponsiveFontSize(screenWidth);
        final isWideScreen = screenWidth > AppTheme.tabletBreakpoint;
        final columns = isWideScreen ? 2 : 1;

        return Column(
          children: [
            Expanded(
              child: GridView.builder(
                padding: EdgeInsets.all(padding),
                gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: screenWidth / columns,
                  crossAxisSpacing: padding,
                  mainAxisSpacing: 10, // Ensure 10px gap between options
                  childAspectRatio: 3, // Adjust aspect ratio to make height responsive
                ),
                itemCount: question['options'].length,
                itemBuilder: (context, index) => _buildOptionItem(
                  context,
                  index,
                  fontSize,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildOptionItem(BuildContext context, int index, double fontSize) {
    final isSelected = selectedAnswer == index;
    final isCorrect = index == correctAnswer;

    return Column(
      children: [
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => onAnswerSelected(index),
            borderRadius: BorderRadius.circular(AppTheme.cardBorderRadius),
            child: Container(
              padding: const EdgeInsets.all(AppTheme.defaultPadding),
              constraints: BoxConstraints(
                minHeight: 30, // Minimum height
                maxHeight: 100, // Maximum height
              ),
              decoration: BoxDecoration(
                border: Border.all(
                  color: isSelected
                      ? (isCorrect
                          ? AppTheme.successColor
                          : AppTheme.errorColor)
                      : Colors.grey.withOpacity(0.3),
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(AppTheme.cardBorderRadius),
                color: isSelected
                    ? (isCorrect
                        ? AppTheme.successColor.withOpacity(0.1)
                        : AppTheme.errorColor.withOpacity(0.1))
                    : AppTheme.surfaceColor,
              ),
              child: Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isSelected
                          ? (isCorrect
                              ? AppTheme.successColor
                              : AppTheme.errorColor)
                          : Theme.of(context).primaryColor.withOpacity(0.1),
                    ),
                    child: Center(
                      child: Text(
                        String.fromCharCode(65 + index),
                        style: TextStyle(
                          color: isSelected
                              ? Colors.white
                              : Theme.of(context).primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Flexible(
                    child: Text(
                      question['options'][index],
                      style: TextStyle(
                        fontSize: fontSize,
                        color: AppTheme.textPrimaryColor,
                      ),
                      maxLines: null,
                      softWrap: true,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
