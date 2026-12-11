import '../../../result/domain/result_model.dart';
import '../../domain/question.dart';

sealed class QuestionsState {
  const QuestionsState();
}

final class QuestionsLoading extends QuestionsState {
  const QuestionsLoading();
}

sealed class QuestionsInProgress extends QuestionsState {
  const QuestionsInProgress(this.questions, this.answers);

  final List<Question> questions;
  final Map<String, int> answers;

  bool get canSubmit =>
      questions.isNotEmpty &&
      questions.every((question) => answers.containsKey(question.id));
}

final class QuestionsLoaded extends QuestionsInProgress {
  const QuestionsLoaded(List<Question> questions) : super(questions, const {});
}

final class AnswersUpdated extends QuestionsInProgress {
  const AnswersUpdated(super.questions, super.answers);
}

final class FetchingResult extends QuestionsState {
  const FetchingResult();
}

final class ResultReady extends QuestionsState {
  const ResultReady(this.result);

  final ResultModel result;
}
