import 'package:chef_ai/application/recipes/recipe_bloc.dart';
import 'package:chef_ai/application/recipes/recipe_state.dart';
import 'package:chef_ai/core/design_system/chef_design_system.dart';
import 'package:chef_ai/core/widgets/chef_app_bar.dart';
import 'package:chef_ai/core/widgets/chef_ui_components.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class RecipesPage extends StatelessWidget {
  const RecipesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ChefAppBar(),
      body: BlocBuilder<RecipeBloc, RecipeState>(
        builder: (context, state) {
          if (state is RecipeLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          final recipes = state is RecipeLoaded ? state.recipes : const [];

          if (recipes.isEmpty) {
            return ChefEmptyState(
              icon: Icons.menu_book,
              title: 'No recipes yet',
              message: 'Save meals from your plan to build your personal recipe collection.',
              actionLabel: 'Go to Planner',
              onAction: () => context.go('/planner'),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(
              ChefSpacing.containerMargin,
              ChefSpacing.xs,
              ChefSpacing.containerMargin,
              ChefSpacing.md,
            ),
            itemCount: recipes.length + 1,
            separatorBuilder: (_, __) => const SizedBox(height: ChefSpacing.sm),
            itemBuilder: (context, index) {
              if (index == 0) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Your Recipes', style: ChefTypography.headlineLgMobile),
                    const SizedBox(height: ChefSpacing.base),
                    Text(
                      '${recipes.length} saved recipes',
                      style: ChefTypography.bodyMd.copyWith(color: ChefColors.onSurfaceVariant),
                    ),
                    const SizedBox(height: ChefSpacing.sm),
                  ],
                );
              }

              final saved = recipes[index - 1];
              final meal = saved.meal;
              final entry = (
                type: 'Recipe',
                meal: meal,
                emoji: '🍽️',
                recipeId: saved.id,
              );

              return MealPlanCard(
                emoji: entry.emoji,
                mealType: entry.type,
                title: meal.name,
                calories: '${meal.calories} kcal',
                protein: '${meal.protein.toStringAsFixed(0)}g',
                carbs: '${meal.carbs.toStringAsFixed(0)}g',
                onTap: () => context.push('/meal-details', extra: entry),
              );
            },
          );
        },
      ),
    );
  }
}
