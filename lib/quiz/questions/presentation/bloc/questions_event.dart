sealed class QuestionsEvent {
  const QuestionsEvent();
}

final class GetQuestions extends QuestionsEvent {
  const GetQuestions(this.categoryId);

  final String categoryId;
}

final class AnswerUpdated extends QuestionsEvent {
  const AnswerUpdated(this.questionId, this.optionIndex);

  final String questionId;
  final int optionIndex;
}

final class Submit extends QuestionsEvent {
  const Submit();
}
