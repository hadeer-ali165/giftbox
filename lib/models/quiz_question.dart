class QuizOption {
  const QuizOption({
    required this.id,
    required this.text,
    this.isCorrect = false,
  });

  final String id;
  final String text;
  final bool isCorrect;
}

class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.text,
    this.options = const [],
  });

  final String id;
  final String text;
  final List<QuizOption> options;
}
