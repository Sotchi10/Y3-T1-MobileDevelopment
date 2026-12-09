import '../model/question.dart';
import '../model/quiz.dart';

class QuizService {
  late Quiz quiz;
  final List<String> _playerAnswers = [];

  QuizService() {
    _createQuestion();
  }

  List<String> get playerAnswers => List.unmodifiable(_playerAnswers);

  void recordAnswer(String answer) {
    _playerAnswers.add(answer);
  }

  int get score {
    int correctAnswers = 0;
    for (int index = 0; index < _playerAnswers.length; index++) {
      if (_playerAnswers[index] == quiz.questions[index].goodAnswer) {
        correctAnswers++;
      }
    }
    return correctAnswers;
  }

  void resetAnswers() {
    _playerAnswers.clear();
  }

  void _createQuestion() {
    Question q1 = const Question(
      title: "Who is the best teacher?",
      possibleAnswers: ["ronan", "hongly", 'leangsiv'],
      goodAnswer: 'ronan',
    );
    Question q2 = const Question(
      title: "Which color is the best?",
      possibleAnswers: ["blue", "red", 'green'],
      goodAnswer: 'red',
    );

    List<Question> myQuestions = [q1, q2];
    quiz = Quiz(title: "Crazy Quizz", questions: myQuestions);
  }
}
