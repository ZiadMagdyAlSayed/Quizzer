import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quizer/features/home/data/categories.dart';
import 'package:quizer/features/home/data/category_model.dart';
import 'package:quizer/features/quiz/data/question_model.dart';
import 'package:quizer/features/quiz/data/quiz_result_model.dart';
import 'package:quizer/features/quiz/presentation/cubit/quiz_state.dart';

class QuizCubit extends Cubit<QuizState> {
  QuizCubit() : super(const QuizState());

  Timer? _timer;

  // timer will start with 60 seconds
  static const int questionDuration = 60;

  // starting quiz
  // cancel the timer then starging it again, and emit ...
  void startQuiz(Category category) {
    _timer!.cancel();

    emit(
      QuizState(
        category: category,
        remainingSeconds: questionDuration,
        lastResult: state.lastResult, //could be null
      ),
    );
    _startTimer();
  }

  // selecting an answer
  void selectAnswer(int selectedIndex) {
    if (state.status != QuizStatus.inprogress || state.isAnswered) {
      return;
    }
    _timer?.cancel(); // caneling the last timer

    // getting the question from its index
    final question = state.category!.questions[state.currentQuestionIndex];

    final isCorrect = selectedIndex == question.correctAnswerIndex;

    emit(
      QuizState(
        category: state.category,
        status: state.status,
        currentQuestionIndex: state.currentQuestionIndex,
        remainingSeconds: state.remainingSeconds,
        selectedAnswerIndex: selectedIndex,
        isAnswered: true,
        correctAnswers: state.correctAnswers + (isCorrect ? 1 : 0),
        incorrectAnswers: state.incorrectAnswers + (isCorrect ? 0 : 1),
        lastResult: state.lastResult,
      ),
    );

    // next question
    void nextQuesion() {
      // do not go to next question until answering
      if (!state.isAnswered) return;

      final totalQuestions = state.category!.questions.length;

      // if it is the last question it will finish the quiz
      if (state.currentQuestionIndex == totalQuestions - 1) {
        finishQuiz();
        return;
      }

      emit(
        QuizState(
          category: state.category,
          status: QuizStatus.inprogress,
          currentQuestionIndex: state.currentQuestionIndex + 1,
          remainingSeconds: questionDuration,
          correctAnswers: state.correctAnswers,
          incorrectAnswers: state.incorrectAnswers,
          lastResult: state.lastResult,
        ),
      );
      _startTimer();
    }
  }

  // starting timer
  void _startTimer() {
    // cancel old timer
    _timer?.cancel();

    // runs a 1-second periodic countdown
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.status != QuizStatus.inprogress || state.isAnswered) {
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
          category: state.category,
          status: state.status,
          currentQuestionIndex: state.currentQuestionIndex,
          remainingSeconds:
              state.remainingSeconds -
              1, // emits every one second and decrement
          correctAnswers: state.correctAnswers,
          incorrectAnswers: state.incorrectAnswers,
          lastResult: state.lastResult,
        ),
      );
    });
  }

  // timeup
  void _timeUp() {
    if (state.isAnswered) return;

    emit(
      QuizState(
        category: state.category,
        status: state.status,
        currentQuestionIndex: state.currentQuestionIndex,
        remainingSeconds: 0,
        isAnswered: true,
        isTimeUp: true,
        correctAnswers: state.correctAnswers,
        incorrectAnswers: state.incorrectAnswers + 1,
        lastResult: state.lastResult,
      ),
    );
  }

  void finishQuiz() {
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

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
