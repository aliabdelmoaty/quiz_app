class Quiz {
  final String title;
  final List<Map<String, dynamic>> questions;

  Quiz({
    required this.title,
    required this.questions,
  });

  factory Quiz.fromJson(Map<String, dynamic> json) {
    return Quiz(
      title: json['title'] as String,
      questions: List<Map<String, dynamic>>.from(json['questions']),
    );
  }
}
