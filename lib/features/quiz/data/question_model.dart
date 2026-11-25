class Question {
  final String question;
  final int correctAnswerIndex;
  final List<String> options;

  const Question({
    required this.question,
    required this.options,
    required this.correctAnswerIndex,
  });
}
