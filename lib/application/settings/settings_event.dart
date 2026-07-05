import 'package:equatable/equatable.dart';

import '../../domain/entities/meal_plan_input.dart';

sealed class SettingsEvent extends Equatable {
  const SettingsEvent();

  @override
  List<Object?> get props => [];
}

final class SettingsLoadRequested extends SettingsEvent {
  const SettingsLoadRequested();
}

final class SettingsUpdateRequested extends SettingsEvent {
  const SettingsUpdateRequested(this.settings);

  final MealPlanInput settings;

  @override
  List<Object?> get props => [settings];
}

final class SettingsClearRequested extends SettingsEvent {
  const SettingsClearRequested();
}
