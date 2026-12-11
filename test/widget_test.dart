import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mytest/main.dart';
import 'package:mytest/quiz/questions/presentation/questions_screen.dart';

void main() {
  testWidgets('Loads categories and opens the selected category', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await tester.pumpAndSettle();

    expect(find.text('Quiz App'), findsOneWidget);
    expect(find.text('Geography'), findsOneWidget);
    expect(find.text('Indian Politics'), findsOneWidget);

    await tester.tap(find.text('History'));
    await tester.pumpAndSettle();

    final screen = tester.widget<QuestionsScreen>(find.byType(QuestionsScreen));
    expect(screen.categoryId, 'history');
    expect(screen.categoryName, 'History');
    expect(
      find.text(
        '1. In which year did India gain independence from British rule?',
      ),
      findsOneWidget,
    );
    expect(find.widgetWithText(RadioListTile<int>, '1947'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Quiz App'), findsOneWidget);
    expect(find.text('History'), findsOneWidget);
  });
}
