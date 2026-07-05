import 'package:chef_ai/application/recipes/recipe_bloc.dart';
import 'package:chef_ai/application/recipes/recipe_event.dart';
import 'package:chef_ai/core/design_system/chef_design_system.dart';
import 'package:chef_ai/core/widgets/chef_app_bar.dart';
import 'package:chef_ai/core/widgets/chef_ui_components.dart';
import 'package:chef_ai/domain/entities/meal.dart';
import 'package:chef_ai/presentation/meal_plan/meal_plan_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MealDetailsPage extends StatelessWidget {
  const MealDetailsPage({super.key, this.entry});

  final MealEntry? entry;

  @override
  Widget build(BuildContext context) {
    final entry = this.entry;

    if (entry == null) {
      return Scaffold(
        appBar: ChefAppBar(
          showBack: true,
          onBack: () => Navigator.of(context).maybePop(),
        ),
        body: const ChefEmptyState(
          icon: Icons.restaurant,
          title: 'No meal selected',
          message: 'Open a meal from your plan to see its full recipe here.',
          actionLabel: 'Go Back',
          onAction: _noop,
        ),
      );
    }

    return Scaffold(
      appBar: ChefAppBar(
        showBack: true,
        onBack: () => Navigator.of(context).maybePop(),
      ),
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          _Hero(entry: entry),
          Padding(
            padding: const EdgeInsets.all(ChefSpacing.sm),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _GlassCard(
                  child: _NutritionBreakdown(
                    meal: entry.meal,
                    showMacroTracker: entry.showMacroTracker,
                  ),
                ),
                const SizedBox(height: ChefSpacing.md),
                _GlassCard(child: _Ingredients(meal: entry.meal)),
                const SizedBox(height: ChefSpacing.md),
                _Preparation(entry: entry),
                const SizedBox(height: 80),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static void _noop() {}
}

class _Hero extends StatelessWidget {
  const _Hero({required this.entry});

  final MealEntry entry;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 320,
      child: Stack(
        fit: StackFit.expand,
        children: [
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [ChefColors.primaryContainer, ChefColors.primary],
              ),
            ),
          ),
          Center(child: Text(entry.emoji, style: const TextStyle(fontSize: 96))),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Color(0xCC012D1D)],
              ),
            ),
          ),
          Positioned(
            left: ChefSpacing.sm,
            right: ChefSpacing.sm,
            bottom: ChefSpacing.md,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.type.toUpperCase(),
                  style: ChefTypography.labelSm.copyWith(color: ChefColors.secondaryContainer),
                ),
                const SizedBox(height: ChefSpacing.base),
                Text(
                  entry.meal.name,
                  style: ChefTypography.headlineLg.copyWith(
                    color: ChefColors.onPrimary,
                    fontSize: 32,
                    fontWeight: FontWeight.w800,
                    height: 1.1,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NutritionBreakdown extends StatelessWidget {
  const _NutritionBreakdown({
    required this.meal,
    required this.showMacroTracker,
  });

  final Meal meal;
  final bool showMacroTracker;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Nutritional Breakdown',
          style: ChefTypography.headlineMd.copyWith(color: ChefColors.primary),
        ),
        const SizedBox(height: ChefSpacing.md),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${meal.calories}',
                  style: ChefTypography.displayLg.copyWith(color: ChefColors.primary),
                ),
                Text('TOTAL CALORIES', style: ChefTypography.labelMd),
              ],
            ),
            if (!showMacroTracker) ...[
              _MacroStat(
                label: 'Protein',
                value: '${meal.protein.toStringAsFixed(0)}g',
                color: ChefColors.primaryContainer,
              ),
              _MacroStat(
                label: 'Carbs',
                value: '${meal.carbs.toStringAsFixed(0)}g',
                color: ChefColors.secondary,
              ),
            ],
          ],
        ),
        if (showMacroTracker) ...[
          const SizedBox(height: ChefSpacing.md),
          MacroProgressBar(
            label: 'Protein',
            value: meal.proteinValueLabel,
            color: ChefColors.primaryContainer,
            progress: (meal.proteinPercentage / 100).clamp(0.0, 1.0),
          ),
          const SizedBox(height: ChefSpacing.sm),
          MacroProgressBar(
            label: 'Carbs',
            value: meal.carbsValueLabel,
            color: ChefColors.secondary,
            progress: (meal.carbsPercentage / 100).clamp(0.0, 1.0),
          ),
          const SizedBox(height: ChefSpacing.sm),
          MacroProgressBar(
            label: 'Calories',
            value: meal.caloriesValueLabel,
            color: ChefColors.tertiaryContainer,
            progress: (meal.caloriesPercentage / 100).clamp(0.0, 1.0),
          ),
        ],
      ],
    );
  }
}

class _MacroStat extends StatelessWidget {
  const _MacroStat({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: ChefTypography.headlineMd.copyWith(color: color),
        ),
        Text(label.toUpperCase(), style: ChefTypography.labelMd),
      ],
    );
  }
}

class _Ingredients extends StatelessWidget {
  const _Ingredients({required this.meal});

  final Meal meal;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Ingredients',
          style: ChefTypography.headlineMd.copyWith(color: ChefColors.primary),
        ),
        const SizedBox(height: ChefSpacing.sm),
        if (meal.ingredients.isEmpty)
          Text(
            'No ingredients provided.',
            style: ChefTypography.bodyMd.copyWith(color: ChefColors.onSurfaceVariant),
          )
        else
          ...meal.ingredients.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: ChefSpacing.xs),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '•',
                    style: ChefTypography.bodyMd.copyWith(color: ChefColors.primary),
                  ),
                  const SizedBox(width: ChefSpacing.xs),
                  Expanded(
                    child: Text(
                      item,
                      style: ChefTypography.bodyMd.copyWith(
                        color: ChefColors.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _Preparation extends StatefulWidget {
  const _Preparation({required this.entry});

  final MealEntry entry;

  @override
  State<_Preparation> createState() => _PreparationState();
}

class _PreparationState extends State<_Preparation> {
  String? _savedRecipeId;

  Meal get meal => widget.entry.meal;

  bool get _isSaved =>
      widget.entry.isSavedRecipe || _savedRecipeId != null;

  String? get _recipeId => widget.entry.recipeId ?? _savedRecipeId;

  void _saveRecipe(BuildContext context) {
    final id = '${meal.name}_${DateTime.now().millisecondsSinceEpoch}';
    context.read<RecipeBloc>().add(RecipeAddRequested(id: id, meal: meal));
    setState(() => _savedRecipeId = id);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Recipe saved to My Recipes.')),
    );
  }

  Future<void> _removeRecipe(BuildContext context) async {
    final recipeId = _recipeId;
    if (recipeId == null) return;

    context.read<RecipeBloc>().add(RecipeDeleteRequested(recipeId));
    if (widget.entry.isSavedRecipe) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Recipe removed from My Recipes.')),
      );
      Navigator.of(context).maybePop();
    } else {
      setState(() => _savedRecipeId = null);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Recipe removed from My Recipes.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(ChefSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Preparation',
              style: ChefTypography.headlineMd.copyWith(color: ChefColors.primary),
            ),
            const SizedBox(height: ChefSpacing.md),
            if (meal.preparationSteps.isEmpty)
              Text(
                'No preparation steps provided.',
                style: ChefTypography.bodyMd.copyWith(color: ChefColors.onSurfaceVariant),
              )
            else
              ...meal.preparationSteps.indexed.map((entry) {
                final index = entry.$1 + 1;
                final step = entry.$2;
                return Padding(
                  padding: const EdgeInsets.only(bottom: ChefSpacing.md),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 20,
                        backgroundColor: ChefColors.secondaryContainer,
                        child: Text(
                          '$index',
                          style: ChefTypography.labelMd.copyWith(
                            color: ChefColors.onSecondaryContainer,
                          ),
                        ),
                      ),
                      const SizedBox(width: ChefSpacing.sm),
                      Expanded(
                        child: Text(
                          step,
                          style: ChefTypography.bodyMd.copyWith(
                            color: ChefColors.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            const Divider(),
            if (_isSaved)
              OutlinedButton(
                onPressed: _recipeId == null ? null : () => _removeRecipe(context),
                style: OutlinedButton.styleFrom(
                  foregroundColor: ChefColors.error,
                  side: const BorderSide(color: ChefColors.error),
                  shape: RoundedRectangleBorder(borderRadius: ChefRadii.mdBorder),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.delete_outline),
                    const SizedBox(width: ChefSpacing.xs),
                    Text('Remove from My Recipes',),
                  ],
                ),
              )
            else
              FilledButton(
                onPressed: () => _saveRecipe(context),
                style: FilledButton.styleFrom(
                  shape: RoundedRectangleBorder(borderRadius: ChefRadii.mdBorder),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.check_circle),
                    const SizedBox(width: ChefSpacing.xs),
                    Text('Save to My Recipes', style: ChefTypography.button),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _GlassCard extends StatelessWidget {
  const _GlassCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(ChefSpacing.md),
      decoration: BoxDecoration(
        color: ChefColors.surfaceContainerLowest.withValues(alpha: 0.8),
        borderRadius: ChefRadii.mdBorder,
        border: Border.all(color: ChefColors.primary.withValues(alpha: 0.05)),
        boxShadow: ChefShadows.card,
      ),
      child: child,
    );
  }
}
