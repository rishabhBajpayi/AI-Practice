import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'local_data/quiz_api_service.dart';
import 'quiz/landing/data/local_category_repository.dart';
import 'quiz/landing/presentation/cubit/categories_cubit.dart';
import 'quiz/landing/presentation/landing_screen.dart';
import 'quiz/questions/data/local_questions_repository.dart';
import 'quiz/questions/domain/questions_repository.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<QuestionsRepository>.value(
      value: const LocalQuestionsRepository(QuizApiService()),
      child: MaterialApp(
        title: 'Quiz App',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4858A8)),
        ),
        home: BlocProvider(
          create: (_) =>
              CategoriesCubit(const LocalCategoryRepository(QuizApiService()))
                ..loadCategories(),
          child: const LandingScreen(),
        ),
      ),
    );
  }
}
