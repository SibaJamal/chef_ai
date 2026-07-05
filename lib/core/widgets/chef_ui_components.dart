import 'package:chef_ai/core/design_system/chef_design_system.dart';
import 'package:flutter/material.dart';

class GoalInputField extends StatelessWidget {
  const GoalInputField({
    super.key,
    required this.label,
    required this.icon,
    required this.suffix,
    required this.controller,
    required this.placeholder,
  });

  final String label;
  final IconData icon;
  final String suffix;
  final TextEditingController controller;
  final String placeholder;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: ChefSpacing.base, bottom: ChefSpacing.base),
          child: Text(label, style: ChefTypography.labelMd),
        ),
        TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          style: ChefTypography.bodyLg,
          decoration: InputDecoration(
            hintText: placeholder,
            prefixIcon: Icon(icon, color: ChefColors.onSurfaceVariant),
            suffixText: suffix,
            suffixStyle: ChefTypography.labelMd,
          ),
        ),
      ],
    );
  }
}

class MealPlanCard extends StatelessWidget {
  const MealPlanCard({
    super.key,
    required this.emoji,
    required this.mealType,
    required this.title,
    required this.calories,
    required this.protein,
    required this.carbs,
    this.onTap,
  });

  final String emoji;
  final String mealType;
  final String title;
  final String calories;
  final String protein;
  final String carbs;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: ChefColors.surfaceContainerLowest,
      borderRadius: ChefRadii.lgBorder,
      child: InkWell(
        onTap: onTap,
        borderRadius: ChefRadii.lgBorder,
        child: Ink(
          padding: const EdgeInsets.all(ChefSpacing.sm),
          decoration: BoxDecoration(
            borderRadius: ChefRadii.lgBorder,
            border: Border.all(color: ChefColors.surfaceVariant),
            boxShadow: ChefShadows.card,
          ),
          child: Row(
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: ChefColors.primaryContainer.withValues(alpha: 0.2),
                  borderRadius: ChefRadii.lgBorder,
                ),
                alignment: Alignment.center,
                child: Text(emoji, style: const TextStyle(fontSize: 28)),
              ),
              const SizedBox(width: ChefSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      mealType.toUpperCase(),
                      style: ChefTypography.labelSm.copyWith(color: ChefColors.primary),
                    ),
                    const SizedBox(height: ChefSpacing.base),
                    Text(
                      title,
                      style: ChefTypography.headlineMd.copyWith(fontSize: 18),
                    ),
                    const SizedBox(height: ChefSpacing.xs),
                    Wrap(
                      spacing: ChefSpacing.base,
                      runSpacing: ChefSpacing.base,
                      children: [
                        _MacroChip(calories, ChefColors.surfaceContainerHigh, ChefColors.onSurfaceVariant),
                        _MacroChip(
                          'P: $protein',
                          ChefColors.secondaryContainer.withValues(alpha: 0.2),
                          ChefColors.secondary,
                        ),
                        _MacroChip(
                          'C: $carbs',
                          ChefColors.tertiaryContainer.withValues(alpha: 0.2),
                          ChefColors.tertiary,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: ChefColors.outlineVariant),
            ],
          ),
        ),
      ),
    );
  }
}

class _MacroChip extends StatelessWidget {
  const _MacroChip(this.text, this.bg, this.fg);

  final String text;
  final Color bg;
  final Color fg;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: ChefSpacing.xs, vertical: ChefSpacing.base),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: ChefRadii.pill,
      ),
      child: Text(text, style: ChefTypography.labelSm.copyWith(color: fg)),
    );
  }
}

class MacroProgressBar extends StatelessWidget {
  const MacroProgressBar({
    super.key,
    required this.label,
    required this.value,
    required this.color,
    required this.progress,
  });

  final String label;
  final String value;
  final Color color;
  final double progress;

  @override
  Widget build(BuildContext context) {
    return Column(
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

class ChefTipBanner extends StatelessWidget {
  const ChefTipBanner({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: ChefSpacing.md, vertical: ChefSpacing.xs),
      decoration: BoxDecoration(
        color: ChefColors.secondaryContainer.withValues(alpha: 0.35),
        borderRadius: ChefRadii.pill,
        border: Border.all(color: ChefColors.primary.withValues(alpha: 0.1)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.lightbulb, size: 18, color: ChefColors.primary),
          const SizedBox(width: ChefSpacing.xs),
          Flexible(
            child: Text(
              message,
              style: ChefTypography.labelMd.copyWith(color: ChefColors.primary),
            ),
          ),
        ],
      ),
    );
  }
}

class ChefEmptyState extends StatelessWidget {
  const ChefEmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    required this.actionLabel,
    required this.onAction,
  });

  final IconData icon;
  final String title;
  final String message;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(ChefSpacing.md),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 64, color: ChefColors.outlineVariant),
            const SizedBox(height: ChefSpacing.sm),
            Text(title, style: ChefTypography.headlineMd, textAlign: TextAlign.center),
            const SizedBox(height: ChefSpacing.xs),
            Text(
              message,
              textAlign: TextAlign.center,
              style: ChefTypography.bodyMd.copyWith(color: ChefColors.onSurfaceVariant),
            ),
            const SizedBox(height: ChefSpacing.md),
            FilledButton(onPressed: onAction, child: Text(actionLabel)),
          ],
        ),
      ),
    );
  }
}
