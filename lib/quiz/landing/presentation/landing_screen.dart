import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../questions/domain/questions_repository.dart';
import '../../questions/presentation/bloc/questions_bloc.dart';
import '../../questions/presentation/bloc/questions_event.dart';
import '../../questions/presentation/questions_screen.dart';
import 'cubit/categories_cubit.dart';
import 'cubit/categories_state.dart';
import 'widgets/category_card.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quiz App')),
      body: SafeArea(
        top: false,
        child: BlocBuilder<CategoriesCubit, CategoriesState>(
          builder: (context, state) => switch (state) {
            CategoriesLoading() => const Center(
              child: CircularProgressIndicator(),
            ),
            CategoriesLoaded(:final categories) => GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 240,
                mainAxisExtent: 152,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                return CategoryCard(
                  category: category,
                  onTap: () {
                    Navigator.of(context).push<void>(
                      MaterialPageRoute<void>(
                        builder: (context) => BlocProvider(
                          create: (context) =>
                              QuestionsBloc(context.read<QuestionsRepository>())
                                ..add(GetQuestions(category.id)),
                          child: QuestionsScreen(
                            categoryId: category.id,
                            categoryName: category.name,
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          },
        ),
      ),
    );
  }
}
