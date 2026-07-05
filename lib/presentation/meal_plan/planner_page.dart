import 'package:chef_ai/application/daily_plan/daily_plan_bloc.dart';
import 'package:chef_ai/application/daily_plan/daily_plan_event.dart';
import 'package:chef_ai/application/settings/settings_bloc.dart';
import 'package:chef_ai/application/settings/settings_event.dart';
import 'package:chef_ai/application/settings/settings_state.dart';
import 'package:chef_ai/domain/entities/meal_plan_input.dart';
import 'package:chef_ai/core/design_system/chef_design_system.dart';
import 'package:chef_ai/core/widgets/chef_app_bar.dart';
import 'package:chef_ai/core/widgets/chef_ui_components.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class PlannerPage extends StatefulWidget {
  const PlannerPage({super.key});

  @override
  State<PlannerPage> createState() => _PlannerPageState();
}

class _PlannerPageState extends State<PlannerPage> {
  final _caloriesController = TextEditingController(text: '2200');
  final _proteinController = TextEditingController(text: '150');
  final _carbsController = TextEditingController(text: '250');
  int _mealsPerDay = 3;
  bool _vegetarian = false;
  bool _initializedFromSettings = false;

  @override
  void dispose() {
    _caloriesController.dispose();
    _proteinController.dispose();
    _carbsController.dispose();
    super.dispose();
  }

  void _applySettings(MealPlanInput settings) {
    _caloriesController.text = '${settings.calories}';
    _proteinController.text = '${settings.protein}';
    _carbsController.text = '${settings.carbs}';
    _mealsPerDay = settings.mealsPerDay;
    _vegetarian = settings.vegetarian;
  }

  MealPlanInput _buildInput() {
    return MealPlanInput(
      calories: int.parse(_caloriesController.text.trim()),
      protein: int.parse(_proteinController.text.trim()),
      carbs: int.parse(_carbsController.text.trim()),
      mealsPerDay: _mealsPerDay,
      vegetarian: _vegetarian,
    );
  }

  void _generatePlan() {
    final calories = int.tryParse(_caloriesController.text.trim());
    final protein = int.tryParse(_proteinController.text.trim());
    final carbs = int.tryParse(_carbsController.text.trim());

    if (calories == null || protein == null || carbs == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter valid numbers for all goals.')),
      );
      return;
    }

    final input = _buildInput();
    context.read<SettingsBloc>().add(SettingsUpdateRequested(input));
    context.read<DailyPlanBloc>().add(DailyPlanGenerateRequested(input));
    context.go('/loading');
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SettingsBloc, SettingsState>(
      listenWhen: (previous, current) =>
          current is SettingsLoaded && current.settings != null,
      listener: (context, state) {
        if (_initializedFromSettings) return;
        if (state is SettingsLoaded && state.settings != null) {
          setState(() {
            _applySettings(state.settings!);
            _initializedFromSettings = true;
          });
        }
      },
      child: Scaffold(
        appBar: const ChefAppBar(),
        body: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: ChefSpacing.md),
          child: Column(
            children: [
              SizedBox(
                height: 200,
                width: double.infinity,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        ChefColors.secondaryContainer.withValues(alpha: 0.25),
                        ChefColors.background,
                      ],
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: ChefSpacing.containerMargin),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Let's Cook Up Your Goals!",
                          textAlign: TextAlign.center,
                          style: ChefTypography.headlineLgMobile,
                        ),
                        const SizedBox(height: ChefSpacing.xs),
                        Text(
                          "Tell us your targets and we'll handle the kitchen math with AI precision.",
                          textAlign: TextAlign.center,
                          style: ChefTypography.bodyMd.copyWith(color: ChefColors.onSurfaceVariant),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Transform.translate(
                offset: const Offset(0, -40),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: ChefSpacing.containerMargin),
                  child: Card(
                    elevation: 0,
                    shadowColor: ChefColors.primary.withValues(alpha: 0.05),
                    shape: RoundedRectangleBorder(
                      borderRadius: ChefRadii.lgBorder,
                      side: const BorderSide(color: ChefColors.surfaceContainerHigh),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(ChefSpacing.md),
                      child: Column(
                        children: [
                          GoalInputField(
                            label: 'Daily Calories',
                            icon: Icons.local_fire_department,
                            suffix: 'kcal',
                            controller: _caloriesController,
                            placeholder: '2,200',
                          ),
                          const SizedBox(height: ChefSpacing.md),
                          GoalInputField(
                            label: 'Protein Goal',
                            icon: Icons.fitness_center,
                            suffix: 'grams',
                            controller: _proteinController,
                            placeholder: '150',
                          ),
                          const SizedBox(height: ChefSpacing.md),
                          GoalInputField(
                            label: 'Carbs Goal',
                            icon: Icons.bakery_dining,
                            suffix: 'grams',
                            controller: _carbsController,
                            placeholder: '250',
                          ),
                          const SizedBox(height: ChefSpacing.md),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text('Meals Per Day', style: ChefTypography.labelMd),
                          ),
                          const SizedBox(height: ChefSpacing.base),
                          Container(
                            padding: const EdgeInsets.all(ChefSpacing.xs),
                            decoration: BoxDecoration(
                              color: ChefColors.surfaceContainerLow,
                              borderRadius: ChefRadii.mdBorder,
                              border: Border.all(color: ChefColors.outlineVariant),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                _StepperButton(
                                  icon: Icons.remove,
                                  onPressed: _mealsPerDay > 3
                                      ? () => setState(() => _mealsPerDay--)
                                      : null,
                                ),
                                Text('$_mealsPerDay', style: ChefTypography.headlineMd),
                                _StepperButton(
                                  icon: Icons.add,
                                  onPressed: _mealsPerDay < 6
                                      ? () => setState(() => _mealsPerDay++)
                                      : null,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: ChefSpacing.md),
                          Container(
                            padding: const EdgeInsets.all(ChefSpacing.xs),
                            decoration: BoxDecoration(
                              color: ChefColors.surfaceContainerLow,
                              borderRadius: ChefRadii.mdBorder,
                              border: Border.all(color: ChefColors.outlineVariant),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.eco, color: ChefColors.primary),
                                const SizedBox(width: ChefSpacing.xs),
                                Expanded(
                                  child: Text(
                                    'Vegetarian Option',
                                    style: ChefTypography.labelMd,
                                  ),
                                ),
                                Switch(
                                  value: _vegetarian,
                                  activeTrackColor: ChefColors.primaryContainer,
                                  onChanged: (v) => setState(() => _vegetarian = v),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: ChefSpacing.sm),
                          FilledButton(
                            onPressed: _generatePlan,
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.auto_awesome),
                                SizedBox(width: ChefSpacing.xs),
                                Text('Generate My Plan'),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: ChefSpacing.containerMargin),
                child: ChefTipBanner(
                  message: 'Pro tip: Higher protein helps with satiety!',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StepperButton extends StatelessWidget {
  const _StepperButton({required this.icon, this.onPressed});

  final IconData icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: ChefColors.surfaceContainerLowest,
      borderRadius: ChefRadii.mdBorder,
      child: InkWell(
        onTap: onPressed,
        borderRadius: ChefRadii.mdBorder,
        child: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            borderRadius: ChefRadii.mdBorder,
            border: Border.all(color: ChefColors.outlineVariant),
          ),
          child: Icon(icon, color: ChefColors.primary),
        ),
      ),
    );
  }
}
