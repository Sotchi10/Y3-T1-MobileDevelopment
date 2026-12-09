import 'package:flutter/material.dart';

import '../../model/question.dart';
import '../theme/theme.dart';

class QuestionResult extends StatelessWidget {
  const QuestionResult({
    super.key,
    required this.question,
    required this.playerAnswer,
  });

  final Question question;
  final String playerAnswer;

  @override
  Widget build(BuildContext context) {
    final isCorrect = playerAnswer == question.goodAnswer;
    final color = isCorrect ? AppTheme.goodAnswer : AppTheme.badAnswer;

    return Card(
      child: ListTile(
        leading: Icon(
          isCorrect ? Icons.check_circle : Icons.cancel,
          color: color,
          semanticLabel: isCorrect ? 'Correct' : 'Incorrect',
        ),
        title: Text(question.title),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Your answer: $playerAnswer', style: TextStyle(color: color)),
            Text('Right answer: ${question.goodAnswer}'),
          ],
        ),
      ),
    );
  }
}
