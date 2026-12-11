import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../result/presentation/result_screen.dart';
import 'bloc/questions_bloc.dart';
import 'bloc/questions_event.dart';
import 'bloc/questions_state.dart';
import 'widgets/question_card.dart';

class QuestionsScreen extends StatelessWidget {
  const QuestionsScreen({
    super.key,
    required this.categoryId,
    required this.categoryName,
  });

  final String categoryId;
  final String categoryName;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<QuestionsBloc, QuestionsState>(
      listenWhen: (_, state) => state is ResultReady,
      listener: (context, state) async {
        if (state is! ResultReady) return;
        // Render the result loader before starting the route transition.
        await WidgetsBinding.instance.endOfFrame;
        if (!context.mounted || ModalRoute.of(context)?.isCurrent != true) {
          return;
        }
        Navigator.of(context).pushReplacement<void, void>(
          MaterialPageRoute<void>(
            builder: (_) => ResultScreen(result: state.result),
          ),
        );
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(title: Text(categoryName)),
          body: SafeArea(
            top: false,
            child: switch (state) {
              QuestionsLoading() => const Center(
                child: CircularProgressIndicator(),
              ),
              FetchingResult() || ResultReady() => const Center(
                child: CircularProgressIndicator(
                  semanticsLabel: 'Preparing your result',
                ),
              ),
              QuestionsInProgress(:final questions) when questions.isEmpty =>
                const Center(child: Text('No questions available.')),
              QuestionsInProgress(:final questions, :final answers) => Column(
                children: [
                  Expanded(
                    child: ListView.separated(
                      padding: const EdgeInsets.all(16),
                      itemCount: questions.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final question = questions[index];
                        final selectedOption = answers[question.id];
                        return QuestionCard(
                          key: ValueKey(question.id),
                          title: '${index + 1}. ${question.text}',
                          options: question.options,
                          selectedOption: selectedOption,
                          onOptionSelected: (option) {
                            context.read<QuestionsBloc>().add(
                              AnswerUpdated(question.id, option),
                            );
                          },
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            '${answers.length} of ${questions.length} answered',
                          ),
                        ),
                        const SizedBox(width: 8),
                        FilledButton(
                          onPressed: state.canSubmit
                              ? () => context.read<QuestionsBloc>().add(
                                  const Submit(),
                                )
                              : null,
                          child: const Text('Submit'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            },
          ),
        );
      },
    );
  }
}
