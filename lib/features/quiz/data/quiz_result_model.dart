class QuizResult {
  final String categoryName;
  final int correctAnswers;
  final int totalQuestions;

  const QuizResult({
    required this.categoryName,
    required this.correctAnswers,
    required this.totalQuestions,
  });

  double get percentage =>
      totalQuestions == 0 ? 0 : correctAnswers / totalQuestions * 100;
}