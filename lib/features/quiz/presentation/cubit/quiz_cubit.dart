import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quizer/features/home/data/category_model.dart';
import 'package:quizer/features/quiz/data/quiz_result_model.dart';

import 'quiz_state.dart';

class QuizCubit extends Cubit<QuizState> {
  QuizCubit() : super(const QuizState());

  Timer? _timer;

  static const int questionDuration = 30;

  // START QUIZ

  void startQuiz(Category category) {
    _timer?.cancel();

    emit(
      QuizState(
        category: category,
        status: QuizStatus.inProgress,
        remainingSeconds: questionDuration,
        lastResult: state.lastResult,
      ),
    );

    _startTimer();
  }

  // SELECT ANSWER

  void selectAnswer(int index) {
  if (state.status != QuizStatus.inProgress) return;

  if (state.isAnswered) return;

  emit(
    QuizState(
      category: state.category,
      status: state.status,
      currentQuestionIndex: state.currentQuestionIndex,
      remainingSeconds: state.remainingSeconds,
      selectedAnswerIndex: index,
      isAnswered: false,
      isTimeUp: false,
      correctAnswers: state.correctAnswers,
      incorrectAnswers: state.incorrectAnswers,
      lastResult: state.lastResult,
    ),
  );
}

  // TIMER

  void _startTimer() {
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.status != QuizStatus.inProgress || state.isAnswered) {
        timer.cancel();
        return;
      }

      if (state.remainingSeconds <= 1) {
        timer.cancel();
        _timeUp();
        return;
      }

      emit(
        QuizState(
          selectedAnswerIndex: state.selectedAnswerIndex,
          category: state.category,
          status: state.status,
          currentQuestionIndex: state.currentQuestionIndex,
          remainingSeconds: state.remainingSeconds - 1,
          correctAnswers: state.correctAnswers,
          incorrectAnswers: state.incorrectAnswers,
          lastResult: state.lastResult,
        ),
      );
    });
  }

// TIME IS UP

void _timeUp() {
  if (state.status != QuizStatus.inProgress || state.isAnswered) {
    return;
  }

  // Submit the currently selected answer.
  submitAnswer();
}

void submitAnswer() {
  if (state.status != QuizStatus.inProgress || state.isAnswered) {
    return;
  }

  final question =
      state.category!.questions[state.currentQuestionIndex];

  final isCorrect =
      state.selectedAnswerIndex == question.correctAnswerIndex;

  _timer?.cancel();

  emit(
    QuizState(
      category: state.category,
      status: state.status,
      currentQuestionIndex: state.currentQuestionIndex,
      remainingSeconds: state.remainingSeconds,
      selectedAnswerIndex: state.selectedAnswerIndex,
      isAnswered: true,
      correctAnswers:
          state.correctAnswers + (isCorrect ? 1 : 0),
      incorrectAnswers:
          state.incorrectAnswers + (isCorrect ? 0 : 1),
      lastResult: state.lastResult,
    ),
  );

  _moveToNextQuestion();
}
  // NEXT QUESTION
  void nextQuestion() {
    if (state.status != QuizStatus.inProgress || !state.isAnswered) {
      return;
    }

    _moveToNextQuestion();
  }

  void _moveToNextQuestion() {
  final nextIndex = state.currentQuestionIndex + 1;

  if (nextIndex >= state.category!.questions.length) {
    finishQuiz();
    return;
  }

  emit(
    QuizState(
      category: state.category,
      status: QuizStatus.inProgress,
      currentQuestionIndex: nextIndex,
      remainingSeconds: questionDuration,
      correctAnswers: state.correctAnswers,
      incorrectAnswers: state.incorrectAnswers,
      lastResult: state.lastResult,
    ),
  );

  _startTimer();
}

  // FINISH QUIZ

  void finishQuiz() {
    if (state.status != QuizStatus.inProgress) return;

    _timer?.cancel();

    final result = QuizResult(
      categoryName: state.category!.name,
      correctAnswers: state.correctAnswers,
      incorrectAnswers: state.incorrectAnswers,
      totalQuestions: state.category!.questions.length,
    );

    emit(
      QuizState(
        category: state.category,
        status: QuizStatus.completed,
        currentQuestionIndex: state.currentQuestionIndex,
        correctAnswers: state.correctAnswers,
        incorrectAnswers: state.incorrectAnswers,
        lastResult: result,
      ),
    );
  }

  // CANCEL QUIZ
  void cancelQuiz() {
    _timer?.cancel();

    emit(QuizState(lastResult: state.lastResult));
  }

  // DISPOSE

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
