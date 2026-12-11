import 'package:flutter/material.dart';

import '../../domain/result_model.dart';

class ResultSummaryCard extends StatelessWidget {
  const ResultSummaryCard({super.key, required this.result});

  final ResultModel result;

  @override
  Widget build(BuildContext context) {
    final gradeLabel = switch (result.grade) {
      ResultGrade.fail => 'Fail',
      ResultGrade.pass => 'Pass',
      ResultGrade.outstanding => 'Outstanding',
    };

    return Card(
      margin: EdgeInsets.zero,
      child: Column(
        children: [
          ListTile(
            title: const Text('Total questions'),
            trailing: Text('${result.totalQuestions}'),
          ),
          ListTile(
            title: const Text('Correct answers'),
            trailing: Text('${result.correctAnswers}'),
          ),
          ListTile(
            title: const Text('Wrong answers'),
            trailing: Text('${result.wrongAnswers}'),
          ),
          ListTile(
            title: const Text('Percentage'),
            trailing: Text('${result.percentage.toStringAsFixed(1)}%'),
          ),
          const Divider(height: 1),
          ListTile(
            title: const Text('Grade'),
            trailing: Text(
              gradeLabel,
              style: Theme.of(context).textTheme.titleSmall,
            ),
          ),
        ],
      ),
    );
  }
}
