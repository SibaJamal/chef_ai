import 'package:equatable/equatable.dart';

import '../../domain/entities/meal_plan.dart';
import '../../domain/entities/meal_plan_input.dart';

sealed class DailyPlanState extends Equatable {
  const DailyPlanState();

  @override
  List<Object?> get props => [];
}

final class DailyPlanInitial extends DailyPlanState {
  const DailyPlanInitial();
}

final class DailyPlanLoading extends DailyPlanState {
  const DailyPlanLoading(this.input);

  final MealPlanInput input;

  @override
  List<Object?> get props => [input];
}

final class DailyPlanLoaded extends DailyPlanState {
  const DailyPlanLoaded({
    this.savedPlan,
    this.savedInput,
    this.currentPlan,
    this.currentInput,
  });

  final MealPlan? savedPlan;
  final MealPlanInput? savedInput;
  final MealPlan? currentPlan;
  final MealPlanInput? currentInput;

  MealPlan? get displayPlan => currentPlan ?? savedPlan;

  MealPlanInput? get displayInput => currentInput ?? savedInput;

  bool get hasSavedPlan => savedPlan != null;

  bool get canSave => currentPlan != null && currentInput != null;

  bool get canRegenerate => currentPlan != null && currentInput != null;

  DailyPlanLoaded copyWith({
    MealPlan? savedPlan,
    MealPlanInput? savedInput,
    MealPlan? currentPlan,
    MealPlanInput? currentInput,
    bool clearCurrentPlan = false,
  }) {
    return DailyPlanLoaded(
      savedPlan: savedPlan ?? this.savedPlan,
      savedInput: savedInput ?? this.savedInput,
      currentPlan: clearCurrentPlan ? null : (currentPlan ?? this.currentPlan),
      currentInput: clearCurrentPlan ? null : (currentInput ?? this.currentInput),
    );
  }

  @override
  List<Object?> get props => [
        savedPlan,
        savedInput,
        currentPlan,
        currentInput,
      ];
}

final class DailyPlanError extends DailyPlanState {
  const DailyPlanError({
    required this.message,
    required this.fallback,
  });

  final String message;
  final DailyPlanLoaded fallback;

  @override
  List<Object?> get props => [message, fallback];
}
