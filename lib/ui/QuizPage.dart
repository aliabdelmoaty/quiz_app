import 'dart:async';
import 'dart:math'; // Add this import

import 'package:flutter/material.dart';
import 'package:quiz_app/constant/quastions.dart';
import 'package:quiz_app/theme/app_theme.dart';
import 'package:quiz_app/ui/QuestionContent.dart';
import 'package:quiz_app/ui/QuizProgressIndicator.dart';
import 'package:quiz_app/ui/start.dart';

class QuizPage extends StatefulWidget {
  final int? currentQuestionIndex;
  List<Map<String, dynamic>> questions;

  QuizPage({
    super.key,
    this.currentQuestionIndex,
    required this.questions,
  }) {
    // Ensure questions is not empty and properly formatted
    if (questions.isEmpty) {
      questions = [
        {
          'question': 'No questions available',
          'options': ['N/A'],
          'correctAnswer': 0,
        }
      ];
    } else {
      questions = Constant.formatQuestionList(questions);
    }
  }

  @override
  _QuizPageState createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> with TickerProviderStateMixin {
  // Changed from SingleTickerProviderStateMixin
  late int _currentQuestionIndex;
  late List<int?> _selectedAnswers;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Timer? _timer; // Change timer declaration to be nullable
  int _timeLeft = 30; // 30 seconds per question
  bool _isTimerActive = false;
  late PageController _pageController;
  late AnimationController _progressAnimationController;
  // Add new field to store original order
  late List<Map<String, dynamic>> originalQuestions;

  // Add these fields to track answers with original question indices
  late List<int> questionOrder;
  late Map<int, int?>
      answerMap; // Maps original question index to selected answer

  @override
  void initState() {
    super.initState();
    // Store original questions order
    originalQuestions = List.from(widget.questions);

    // Initialize question order tracking
    questionOrder = List.generate(widget.questions.length, (index) => index);
    answerMap = {};

    // Only shuffle if starting fresh
    if (widget.currentQuestionIndex == null) {
      var rng = Random();
      for (var i = questionOrder.length - 1; i > 0; i--) {
        var j = rng.nextInt(i + 1);
        var temp = questionOrder[i];
        questionOrder[i] = questionOrder[j];
        questionOrder[j] = temp;

        // Shuffle the actual questions in the same way
        var tempQ = widget.questions[i];
        widget.questions[i] = widget.questions[j];
        widget.questions[j] = tempQ;
      }
    }

    _selectedAnswers = List.filled(widget.questions.length, null);
    _currentQuestionIndex = widget.currentQuestionIndex ?? 0;
    _pageController = PageController(initialPage: _currentQuestionIndex);
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _progressAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _timer = null; // Initialize timer as null

    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel(); // Check if timer exists before canceling
    _animationController.dispose();
    _pageController.dispose();
    _progressAnimationController.dispose();
    super.dispose();
  }

  void _startTimer() {
    _timer?.cancel(); // Cancel existing timer if any

    if (!_isTimerActive) return;

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_timeLeft > 0) {
        setState(() {
          _timeLeft--;
        });
      } else {
        timer.cancel();
        // Show timeout dialog and auto-submit answer
        _handleTimeOut();
      }
    });
  }

  void _handleTimeOut() {
    if (_selectedAnswers[_currentQuestionIndex] == null) {
      final currentQuestion = widget.questions[_currentQuestionIndex];
      final correctAnswer = currentQuestion['correctAnswer'];

      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          title: const Row(
            children: [
              Icon(Icons.timer_off, color: Colors.red),
              SizedBox(width: 10),
              Text('Time\'s Up!'),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'The correct answer was:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                currentQuestion['options'][correctAnswer],
                style: const TextStyle(color: Colors.green),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _navigateToNextQuestion();
              },
              child: const Text('Continue'),
            ),
          ],
        ),
      );
    }
  }

  void _toggleTimer() {
    setState(() {
      _isTimerActive = !_isTimerActive;
      if (_isTimerActive) {
        _startTimer();
      } else {
        _timer?.cancel();
      }
    });
  }

  void _showAnswerFeedback(
      bool isCorrect, int selectedAnswer, String correctAnswer) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        child: AlertDialog(
          title: Row(
            children: [
              Icon(
                isCorrect ? Icons.check_circle : Icons.cancel,
                color: isCorrect ? Colors.green : Colors.red,
                size: 30,
              ),
              const SizedBox(width: 10),
              Text(
                isCorrect ? 'Correct!' : 'Incorrect',
                style: TextStyle(
                  color: isCorrect ? Colors.green : Colors.red,
                ),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!isCorrect) ...[
                const Text(
                  'Your answer:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  widget.questions[_currentQuestionIndex]['options']
                      [selectedAnswer],
                  style: const TextStyle(color: Colors.red),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Correct answer:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  widget.questions[_currentQuestionIndex]['answer'],
                  style: const TextStyle(color: Colors.green),
                ),
              ] else
                const Text('Great job! Moving to next question...'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _navigateToNextQuestion();
              },
              child: const Text('Continue'),
            ),
          ],
        ),
      ),
    );
  }

  void _handleAnswer(int? value) {
    if (value != null) {
      setState(() {
        // Store answer using original question index
        answerMap[questionOrder[_currentQuestionIndex]] = value;
        _selectedAnswers[_currentQuestionIndex] = value;
      });

      final currentQuestion = widget.questions[_currentQuestionIndex];
      final correctAnswer = currentQuestion['answer'];
      final correctAnswerIndex =
          (currentQuestion['options'] as List).indexOf(correctAnswer);
      final isCorrect = value == correctAnswerIndex;
      _timer?.cancel(); // Cancel timer when answer is selected

      _showAnswerFeedback(
        isCorrect,
        value,
        correctAnswer,
      );
    }
  }

  void _navigateToNextQuestion() {
    if (_currentQuestionIndex < widget.questions.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
      setState(() {
        _currentQuestionIndex++;
        _timeLeft = 30;
        if (_isTimerActive) _startTimer();
      });
      _progressAnimationController.forward(from: 0.0);
    } else {
      _submitQuiz();
    }
  }

  void _submitQuiz() {
    _timer?.cancel(); // Add null check here
    int correctAnswers = 0;
    int unanswered = 0;

    for (int i = 0; i < widget.questions.length; i++) {
      if (_selectedAnswers[i] == null) {
        unanswered++;
      } else if (_selectedAnswers[i] == widget.questions[i]['answer']) {
        correctAnswers++;
      }
    }

    final percentage = (correctAnswers * 100 / widget.questions.length).round();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Quiz Complete!'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.emoji_events,
              size: 50,
              color: Colors.amber,
            ),
            const SizedBox(height: 16),
            Text(
              'You got $correctAnswers/${widget.questions.length} correct!',
              style: const TextStyle(fontSize: 18),
            ),
            Text(
              'Score: $percentage%',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            if (unanswered > 0)
              Text(
                'Unanswered questions: $unanswered',
                style: const TextStyle(color: Colors.red),
              ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _currentQuestionIndex = 0;
                _selectedAnswers.fillRange(0, _selectedAnswers.length, null);
                _timeLeft = 30;
                if (_isTimerActive) _startTimer();
              });
            },
            child: const Text('Try Again'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _showAnswerReview();
            },
            child: const Text('Review Answers'),
          ),
        ],
      ),
    );
  }

  void _showAnswerReview() {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const Text(
                'Answer Review',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.builder(
                  itemCount: widget.questions.length,
                  itemBuilder: (context, index) {
                    // Get original question index
                    final originalIndex = questionOrder[index];
                    final question = widget.questions[index];
                    final userAnswer = answerMap[originalIndex];
                    final correctAnswer = question['answer'];
                    final correctAnswerIndex =
                        (question['options'] as List).indexOf(correctAnswer);

                    return Card(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Question ${index + 1}:',
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(question['question']),
                            const SizedBox(height: 8),
                            if (userAnswer != null)
                              Text(
                                'Your answer: ${question['options'][userAnswer]}',
                                style: TextStyle(
                                  color: userAnswer == correctAnswerIndex
                                      ? Colors.green
                                      : Colors.red,
                                ),
                              )
                            else
                              const Text(
                                'No answer',
                                style: TextStyle(color: Colors.orange),
                              ),
                            Text(
                              'Correct answer: $correctAnswer',
                              style: const TextStyle(color: Colors.green),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Close'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Add null check and boundary check
    if (widget.questions.isEmpty ||
        _currentQuestionIndex >= widget.questions.length) {
      return const Scaffold(
        body: Center(
          child: Text('No questions available'),
        ),
      );
    }

    final question = widget.questions[_currentQuestionIndex];
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const StartQuiz()),
              (Route<dynamic> route) => false,
            );
          },
        ),
        actions: [
          IconButton(
            icon: Icon(_isTimerActive ? Icons.timer : Icons.timer_off),
            onPressed: _toggleTimer,
            tooltip: _isTimerActive ? 'Disable Timer' : 'Enable Timer',
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  if (_isTimerActive) ...[
                    TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0, end: _timeLeft / 30),
                      duration: const Duration(milliseconds: 300),
                      builder: (context, value, _) {
                        return Stack(
                          alignment: Alignment.center,
                          children: [
                            CircularProgressIndicator(
                              value: value,
                              backgroundColor: Colors.grey[300],
                              valueColor: AlwaysStoppedAnimation<Color>(
                                _timeLeft > 10 ? Colors.green : Colors.red,
                              ),
                            ),
                            Text(
                              '$_timeLeft',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                    const SizedBox(width: 16),
                  ],
                  TextButton(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    Questions(questions: widget.questions)));
                      },
                      child: Text(
                        'Question ${_currentQuestionIndex + 1}/${widget.questions.length}',
                        style: const TextStyle(
                          color: AppTheme.surfaceColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ))
                ],
              ),
            ),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return Column(
            children: [
              QuizProgressIndicator(
                currentQuestionIndex: _currentQuestionIndex,
                totalQuestions: widget.questions.length,
              ),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: widget.questions.length,
                  itemBuilder: (context, index) {
                    return AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      child: QuestionContent(
                        constraints: constraints,
                        question: widget.questions[index],
                        selectedAnswer: _selectedAnswers[index],
                        onAnswerSelected: _handleAnswer,
                        correctAnswer: widget.questions[index]['answer'],
                        key: ValueKey(index),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class Questions extends StatefulWidget {
  final List<Map<String, dynamic>> questions;
  const Questions({super.key, required this.questions});

  @override
  State<Questions> createState() => _QuestionsState();
}

class _QuestionsState extends State<Questions> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Questions'),
      ),
      body: GridView.count(
        crossAxisCount: 6,
        padding: const EdgeInsets.all(16),
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        children: [
          for (int i = 0; i < widget.questions.length; i++)
            Card(
              elevation: 4,
              child: InkWell(
                onTap: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (context) => QuizPage(
                        currentQuestionIndex: i,
                        questions: [...widget.questions],
                      ),
                    ),
                    (Route<dynamic> route) => false,
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Center(
                    child: Text(
                      '${i + 1}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
