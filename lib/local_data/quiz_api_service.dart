import 'quiz_categories.dart';
import 'quiz_questions.dart';

class QuizApiService {
  const QuizApiService();

  /// GET /categories
  Future<List<Map<String, Object>>> getCategories() async => quizCategories;

  /// GET /questions/{category_id}. Unknown categories return an empty list.
  Future<List<Map<String, Object>>> getQuestions(String categoryId) async =>
      quizQuestions[categoryId] ?? const [];
}
