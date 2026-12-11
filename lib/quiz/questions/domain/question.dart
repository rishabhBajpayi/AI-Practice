class Question {
  const Question({
    required this.id,
    required this.text,
    required this.options,
    required this.correctOptionIndex,
  });

  factory Question.fromJson(Map<String, Object?> json) {
    final options = List<String>.unmodifiable(json['options'] as List);
    final answer = json['answer'] as int;
    if (options.length != 4 || answer < 0 || answer >= options.length) {
      throw FormatException(
        'Expected four options and a valid answer index',
        json,
      );
    }

    return Question(
      id: json['id'] as String,
      text: json['question'] as String,
      options: options,
      correctOptionIndex: answer,
    );
  }

  final String id;
  final String text;
  final List<String> options;
  final int correctOptionIndex;
}
