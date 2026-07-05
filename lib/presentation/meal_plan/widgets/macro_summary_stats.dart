import 'package:chef_ai/core/design_system/chef_design_system.dart';
import 'package:chef_ai/domain/entities/meal_plan.dart';
import 'package:chef_ai/presentation/meal_plan/meal_plan_extensions.dart';
import 'package:flutter/material.dart';

class MacroSummaryStats extends StatelessWidget {
  const MacroSummaryStats({
    super.key,
    required this.mealPlan,
    required this.targetCalories,
    required this.targetProtein,
    required this.targetCarbs,
  });

  final MealPlan mealPlan;
  final int targetCalories;
  final int targetProtein;
  final int targetCarbs;

  @override
  Widget build(BuildContext context) {
    final caloriesProgress = (mealPlan.totalCalories / targetCalories).clamp(0.0, 1.0);
    final proteinProgress = (mealPlan.protein / targetProtein).clamp(0.0, 1.0);
    final carbsProgress = (mealPlan.totalCarbs / targetCarbs).clamp(0.0, 1.0);

    return Container(
      padding: const EdgeInsets.all(ChefSpacing.sm),
      decoration: BoxDecoration(
        color: ChefColors.background.withValues(alpha: 0.85),
        borderRadius: ChefRadii.xlBorder,
        border: Border.all(color: ChefColors.surfaceVariant),
        boxShadow: ChefShadows.card,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Daily Stats',
            style: ChefTypography.headlineMd.copyWith(
              color: ChefColors.primary,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: ChefSpacing.sm),
          _StatRow(
            label: 'Calories',
            value: '${mealPlan.totalCalories} / $targetCalories kcal',
            progress: caloriesProgress,
            color: ChefColors.primaryContainer,
          ),
          const SizedBox(height: ChefSpacing.sm),
          _StatRow(
            label: 'Protein',
            value: '${mealPlan.protein.toStringAsFixed(0)} / $targetProtein g',
            progress: proteinProgress,
            color: ChefColors.secondary,
          ),
          const SizedBox(height: ChefSpacing.sm),
          _StatRow(
            label: 'Carbs',
            value: '${mealPlan.totalCarbs.toStringAsFixed(0)} / $targetCarbs g',
            progress: carbsProgress,
            color: ChefColors.tertiaryContainer,
          ),
        ],
      ),
    );
  }
}

class _StatRow extends StatelessWidget {
  const _StatRow({
    required this.label,
    required this.value,
    required this.progress,
    required this.color,
  });

  final String label;
  final String value;
  final double progress;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: ChefTypography.labelMd),
            Text(value, style: ChefTypography.labelMd.copyWith(color: ChefColors.primary)),
          ],
        ),
        const SizedBox(height: ChefSpacing.base),
        ClipRRect(
          borderRadius: ChefRadii.pill,
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 12,
            backgroundColor: ChefColors.surfaceContainerHighest,
            color: color,
          ),
        ),
      ],
    );
  }
}
