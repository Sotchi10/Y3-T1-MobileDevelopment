import 'package:flutter/material.dart';

import '../../service/quiz_service.dart';
import '../theme/theme.dart';
import 'questions/question_screen.dart';
import 'result/result_screen.dart';
import 'welcome/welcome_screen.dart';

class QuizApp extends StatefulWidget {
  final QuizService quizService;

  const QuizApp({super.key, required this.quizService});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  bool _quizStarted = false;
  int _questionIndex = 0;

  void onStartPressed() {
    setState(() {
      _quizStarted = true;
    });
  }

  void onAnswerSelected(String answer) {
    setState(() {
      widget.quizService.recordAnswer(answer);
      _questionIndex++;
    });
  }

  void onReStartPressed() {
    setState(() {
      _quizStarted = false;
      _questionIndex = 0;
      widget.quizService.resetAnswers();
    });
  }

  @override
  Widget build(BuildContext context) {
    final quiz = widget.quizService.quiz;
    final Widget screen;
    if (!_quizStarted) {
      screen = WelcomeScreen(
        title: quiz.title,
        onStartPresssed: onStartPressed,
      );
    } else if (_questionIndex < quiz.questions.length) {
      screen = QuestionScreen(
        question: quiz.questions[_questionIndex],
        onAnswerSelected: onAnswerSelected,
      );
    } else {
      screen = ResultScreen(
        score: widget.quizService.score,
        questions: quiz.questions,
        playerAnswers: widget.quizService.playerAnswers,
        onReStartPressed: onReStartPressed,
      );
    }

    return MaterialApp(
      home: Scaffold(
        backgroundColor: AppTheme.primaryColor,
        body: Center(child: screen),
      ),
    );
  }
}
