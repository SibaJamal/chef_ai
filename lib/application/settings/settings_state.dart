import 'package:equatable/equatable.dart';

import '../../domain/entities/meal_plan_input.dart';

sealed class SettingsState extends Equatable {
  const SettingsState();

  @override
  List<Object?> get props => [];
}

final class SettingsInitial extends SettingsState {
  const SettingsInitial();
}

final class SettingsLoading extends SettingsState {
  const SettingsLoading();
}

final class SettingsLoaded extends SettingsState {
  const SettingsLoaded({this.settings, this.errorMessage});

  final MealPlanInput? settings;
  final String? errorMessage;

  SettingsLoaded copyWith({
    MealPlanInput? settings,
    String? errorMessage,
    bool clearError = false,
  }) {
    return SettingsLoaded(
      settings: settings ?? this.settings,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [settings, errorMessage];
}
