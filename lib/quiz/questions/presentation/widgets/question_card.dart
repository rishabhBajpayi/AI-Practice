import 'package:flutter/material.dart';

class QuestionCard extends StatelessWidget {
  const QuestionCard({
    super.key,
    required this.title,
    required this.options,
    required this.selectedOption,
    required this.onOptionSelected,
  });

  final String title;
  final List<String> options;
  final int? selectedOption;
  final ValueChanged<int> onOptionSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: RadioGroup<int>(
        groupValue: selectedOption,
        onChanged: (value) {
          if (value != null) onOptionSelected(value);
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(title, style: theme.textTheme.titleMedium),
            ),
            for (final (index, option) in options.indexed)
              RadioListTile<int>(
                value: index,
                title: Text(option),
                selected: selectedOption == index,
                selectedTileColor: theme.colorScheme.primaryContainer,
              ),
          ],
        ),
      ),
    );
  }
}
