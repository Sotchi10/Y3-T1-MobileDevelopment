import 'package:flutter/material.dart';

import '../../../model/question.dart';
import '../../widgets/app_button.dart';
import '../../widgets/question_result.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({
    super.key,
    required this.score,
    required this.questions,
    required this.playerAnswers,
    required this.onReStartPressed,
  });

  final int score;
  final List<Question> questions;
  final List<String> playerAnswers;
  final VoidCallback onReStartPressed;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "You got $score on ${questions.length} questions",
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 25, color: Colors.white),
          ),
          const SizedBox(height: 20),
          for (int index = 0; index < questions.length; index++)
            QuestionResult(
              question: questions[index],
              playerAnswer: playerAnswers[index],
            ),
          const SizedBox(height: 30),
          AppButton(
            "Restart Quiz",
            onTap: onReStartPressed,
            icon: Icons.restart_alt,
          ),
        ],
      ),
    );
  }
}
