import 'package:equatable/equatable.dart';

import '../../domain/entities/meal_plan_input.dart';

sealed class DailyPlanEvent extends Equatable {
  const DailyPlanEvent();

  @override
  List<Object?> get props => [];
}

final class DailyPlanStarted extends DailyPlanEvent {
  const DailyPlanStarted();
}

final class DailyPlanGenerateRequested extends DailyPlanEvent {
  const DailyPlanGenerateRequested(this.input);

  final MealPlanInput input;

  @override
  List<Object?> get props => [input];
}

final class DailyPlanSaveRequested extends DailyPlanEvent {
  const DailyPlanSaveRequested();
}

final class DailyPlanRegenerateRequested extends DailyPlanEvent {
  const DailyPlanRegenerateRequested();
}

final class DailyPlanReset extends DailyPlanEvent {
  const DailyPlanReset();
}

final class DailyPlanErrorDismissed extends DailyPlanEvent {
  const DailyPlanErrorDismissed();
}
