import 'package:chef_ai/application/daily_plan/daily_plan_bloc.dart';
import 'package:chef_ai/application/daily_plan/daily_plan_event.dart';
import 'package:chef_ai/application/daily_plan/daily_plan_state.dart';
import 'package:chef_ai/core/design_system/chef_design_system.dart';
import 'package:chef_ai/core/widgets/chef_app_bar.dart';
import 'package:chef_ai/core/widgets/chef_ui_components.dart';
import 'package:chef_ai/presentation/meal_plan/meal_plan_extensions.dart';
import 'package:chef_ai/presentation/meal_plan/widgets/macro_summary_stats.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class DailyMealPlanPage extends StatelessWidget {
  const DailyMealPlanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ChefAppBar(),
      body: BlocBuilder<DailyPlanBloc, DailyPlanState>(
        builder: (context, state) {
          if (state is DailyPlanLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is! DailyPlanLoaded || state.displayPlan == null) {
            return ChefEmptyState(
              icon: Icons.event_note,
              title: 'No meal plan yet',
              message: 'Set your goals and generate a plan to see your daily menu here.',
              actionLabel: 'Set Your Goals',
              onAction: () => context.go('/planner'),
            );
          }

          final mealPlan = state.displayPlan!;
          final input = state.displayInput!;
          final entries = mealPlan.mealEntries;

          return ListView(
            padding: const EdgeInsets.fromLTRB(
              ChefSpacing.containerMargin,
              ChefSpacing.xs,
              ChefSpacing.containerMargin,
              ChefSpacing.xl,
            ),
            children: [
              Text('Bon Appétit! Here\u2019s your plan.', style: ChefTypography.headlineLgMobile),
              const SizedBox(height: ChefSpacing.base),
              Text(
                mealPlan.vegetarian
                    ? 'Your AI-curated vegetarian menu for today.'
                    : 'Your AI-curated menu for today.',
                style: ChefTypography.bodyMd.copyWith(color: ChefColors.onSurfaceVariant),
              ),
              if (state.hasSavedPlan && state.currentPlan == null) ...[
                const SizedBox(height: ChefSpacing.sm),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: ChefSpacing.sm,
                    vertical: ChefSpacing.xs,
                  ),
                  decoration: BoxDecoration(
                    color: ChefColors.secondaryContainer.withValues(alpha: 0.35),
                    borderRadius: ChefRadii.pill,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.check_circle, size: 16, color: ChefColors.primary),
                      const SizedBox(width: ChefSpacing.xs),
                      Text(
                        'Approved plan',
                        style: ChefTypography.labelMd.copyWith(color: ChefColors.primary),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: ChefSpacing.md),
              MacroSummaryStats(
                mealPlan: mealPlan,
                targetCalories: input.calories,
                targetProtein: input.protein,
                targetCarbs: input.carbs,
              ),
              const SizedBox(height: ChefSpacing.md),
              ...entries.map(
                (entry) => Padding(
                  padding: const EdgeInsets.only(bottom: ChefSpacing.sm),
                  child: MealPlanCard(
                    emoji: entry.emoji,
                    mealType: entry.type,
                    title: entry.meal.name,
                    calories: '${entry.meal.calories} kcal',
                    protein: '${entry.meal.protein.toStringAsFixed(0)}g',
                    carbs: '${entry.meal.carbs.toStringAsFixed(0)}g',
                    onTap: () => context.push('/meal-details', extra: entry),
                  ),
                ),
              ),
              const SizedBox(height: ChefSpacing.md),
              if (state.canSave)
                FilledButton.icon(
                  onPressed: () {
                    context.read<DailyPlanBloc>().add(const DailyPlanSaveRequested());
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Plan approved and saved for today.')),
                    );
                  },
                  icon: const Icon(Icons.check_circle),
                  label: const Text('Approve this plan'),
                ),
              if (state.canSave) const SizedBox(height: ChefSpacing.sm),
              if (state.canRegenerate)
                OutlinedButton.icon(
                  onPressed: () {
                    context.read<DailyPlanBloc>().add(const DailyPlanRegenerateRequested());
                    context.go('/loading');
                  },
                  icon: const Icon(Icons.refresh),
                  label: const Text('Regenerate plan'),
                ),
            ],
          );
        },
      ),
    );
  }
}
