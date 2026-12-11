enum ResultGrade { fail, pass, outstanding }

class ResultModel {
  const ResultModel({
    required this.totalQuestions,
    required this.correctAnswers,
    required this.wrongAnswers,
    required this.percentage,
    required this.grade,
  });

  factory ResultModel.fromScore({
    required int totalQuestions,
    required int correctAnswers,
  }) {
    if (totalQuestions <= 0 ||
        correctAnswers < 0 ||
        correctAnswers > totalQuestions) {
      throw ArgumentError(
        'The score must be between zero and the positive question total.',
      );
    }

    final percentage = correctAnswers * 100 / totalQuestions;
    return ResultModel(
      totalQuestions: totalQuestions,
      correctAnswers: correctAnswers,
      wrongAnswers: totalQuestions - correctAnswers,
      percentage: percentage,
      grade: switch (percentage) {
        < 40 => ResultGrade.fail,
        < 80 => ResultGrade.pass,
        _ => ResultGrade.outstanding,
      },
    );
  }

  final int totalQuestions;
  final int correctAnswers;
  final int wrongAnswers;

  /// Percentage on a scale of 0 to 100.
  final double percentage;
  final ResultGrade grade;
}
