import 'package:bloc/bloc.dart';

import '../../../result/domain/result_model.dart';
import '../../domain/questions_repository.dart';
import 'questions_event.dart';
import 'questions_state.dart';

class QuestionsBloc extends Bloc<QuestionsEvent, QuestionsState> {
  QuestionsBloc(this._repository) : super(const QuestionsLoading()) {
    on<GetQuestions>(_getQuestions);
    on<AnswerUpdated>(_updateAnswer);
    on<Submit>(_submit);
  }

  final QuestionsRepository _repository;

  Future<void> _getQuestions(
    GetQuestions event,
    Emitter<QuestionsState> emit,
  ) async {
    if (state is FetchingResult || state is ResultReady) return;
    emit(const QuestionsLoading());
    final questions = await _repository.getQuestions(event.categoryId);
    if (!emit.isDone) {
      emit(QuestionsLoaded(questions));
    }
  }

  void _updateAnswer(AnswerUpdated event, Emitter<QuestionsState> emit) {
    final current = state;
    if (current is! QuestionsInProgress) return;

    final question = current.questions
        .where((question) => question.id == event.questionId)
        .firstOrNull;
    if (question == null ||
        event.optionIndex < 0 ||
        event.optionIndex >= question.options.length) {
      return;
    }
    if (current.answers[event.questionId] == event.optionIndex) return;

    emit(
      AnswersUpdated(
        current.questions,
        Map.unmodifiable({
          ...current.answers,
          event.questionId: event.optionIndex,
        }),
      ),
    );
  }

  void _submit(Submit event, Emitter<QuestionsState> emit) {
    final current = state;
    if (current is! QuestionsInProgress || !current.canSubmit) return;

    emit(const FetchingResult());
    final total = current.questions.length;
    final correct = current.questions
        .where(
          (question) =>
              current.answers[question.id] == question.correctOptionIndex,
        )
        .length;
    emit(
      ResultReady(
        ResultModel.fromScore(totalQuestions: total, correctAnswers: correct),
      ),
    );
  }
}
