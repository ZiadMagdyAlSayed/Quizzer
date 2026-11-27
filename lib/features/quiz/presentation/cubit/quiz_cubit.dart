import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quizer/features/home/data/category_model.dart';
import 'package:quizer/features/quiz/data/quiz_result_model.dart';
import 'quiz_state.dart';

class QuizCubit extends Cubit<QuizState> {
  QuizCubit() : super(const QuizState());

  Timer? _timer;

  static const int questionDuration = 60;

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


  void selectAnswer(int selectedIndex) {
    if (state.status != QuizStatus.inProgress ||
        state.isAnswered) {
      return;
    }

    _timer?.cancel();

    final question =
        state.category!.questions[state.currentQuestionIndex];

    final isCorrect =
        selectedIndex == question.correctAnswerIndex;

    emit(
      QuizState(
        category: state.category,
        status: state.status,
        currentQuestionIndex: state.currentQuestionIndex,
        remainingSeconds: state.remainingSeconds,
        selectedAnswerIndex: selectedIndex,
        isAnswered: true,
        correctAnswers:
            state.correctAnswers + (isCorrect ? 1 : 0),
        incorrectAnswers:
            state.incorrectAnswers + (isCorrect ? 0 : 1),
        lastResult: state.lastResult,
      ),
    );
  }

  // TIMER

  void _startTimer() {
    _timer?.cancel();

    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        if (state.status != QuizStatus.inProgress ||
            state.isAnswered) {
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
            remainingSeconds: state.remainingSeconds - 1,
            correctAnswers: state.correctAnswers,
            incorrectAnswers: state.incorrectAnswers,
            lastResult: state.lastResult,
          ),
        );
      },
    );
  }

  // TIME IS UP


  void _timeUp() {
    if (state.status != QuizStatus.inProgress ||
        state.isAnswered) {
      return;
    }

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

    // Give the user a moment to see that time is up.
    Future.delayed(const Duration(milliseconds: 700), () {
      if (isClosed) return;

      // Make sure the user hasn't left or changed questions.
      if (state.status == QuizStatus.inProgress &&
          state.isTimeUp) {
        _moveToNextQuestion();
      }
    });
  }

  // NEXT QUESTION
  void nextQuestion() {
    if (state.status != QuizStatus.inProgress ||
        !state.isAnswered) {
      return;
    }

    _moveToNextQuestion();
  }

  void _moveToNextQuestion() {
    _timer?.cancel();

    final totalQuestions = state.category!.questions.length;

    // Is this the last question?
    if (state.currentQuestionIndex == totalQuestions - 1) {
      finishQuiz();
      return;
    }

    emit(
      QuizState(
        category: state.category,
        status: QuizStatus.inProgress,
        currentQuestionIndex: state.currentQuestionIndex + 1,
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

    emit(
      QuizState(
        lastResult: state.lastResult,
      ),
    );
  }

 
  // DISPOSE

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}