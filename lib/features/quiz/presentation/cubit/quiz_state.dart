import 'package:quizer/features/home/data/category_model.dart';
import 'package:quizer/features/quiz/data/quiz_result_model.dart';

enum QuizStatus { initial, inProgress, completed }

class QuizState {
  final Category? category;
  final QuizStatus status;

  final int currentQuestionIndex;
  final int remainingSeconds;

  final int? selectedAnswerIndex;
  final bool isTimeUp;
  final bool isAnswered;

  final int correctAnswers;
  final int incorrectAnswers;

  // last Sucessfully completed quiz
  final QuizResult? lastResult;

  const QuizState({
    this.category,
    this.status = QuizStatus.initial,
    this.currentQuestionIndex = 0,
    this.remainingSeconds = 60,
    this.selectedAnswerIndex,
    this.isAnswered = false,
    this.isTimeUp = false,
    this.correctAnswers = 0,
    this.incorrectAnswers = 0,
    this.lastResult,
  });
}
