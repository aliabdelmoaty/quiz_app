import 'dart:convert';
import 'package:quiz_app/models/quiz_model.dart';
import 'package:quiz_app/constant/quastions.dart';

class QuizService {
  Future<List<Quiz>> getQuizzes() async {
    // For now, return a static list of quizzes
    // Later you can modify this to load from API or file
    return [
      Quiz(
        title: 'Operating Systems',
        questions: Constant.getFormattedQuestions(),
      ),
      // Add more quizzes here
    ];
  }

  Future<Quiz> loadQuizFromJson(String jsonString) async {
    final Map<String, dynamic> data = json.decode(jsonString);
    return Quiz.fromJson(data);
  }
}
