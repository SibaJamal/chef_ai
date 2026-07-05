import 'package:chef_ai/domain/repositories/settings_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'settings_event.dart';
import 'settings_state.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  SettingsBloc({required SettingsRepository settingsRepository})
      : _settingsRepository = settingsRepository,
        super(const SettingsInitial()) {
    on<SettingsLoadRequested>(_onLoadRequested);
    on<SettingsUpdateRequested>(_onUpdateRequested);
    on<SettingsClearRequested>(_onClearRequested);
  }

  final SettingsRepository _settingsRepository;

  Future<void> _onLoadRequested(
    SettingsLoadRequested event,
    Emitter<SettingsState> emit,
  ) async {
    emit(const SettingsLoading());
    try {
      final settings = await _settingsRepository.loadSettings();
      emit(SettingsLoaded(settings: settings));
    } catch (error) {
      emit(SettingsLoaded(errorMessage: error.toString()));
    }
  }

  Future<void> _onUpdateRequested(
    SettingsUpdateRequested event,
    Emitter<SettingsState> emit,
  ) async {
    try {
      await _settingsRepository.saveSettings(event.settings);
      emit(SettingsLoaded(settings: event.settings));
    } catch (error) {
      final current = state;
      if (current is SettingsLoaded) {
        emit(current.copyWith(errorMessage: error.toString()));
      }
    }
  }

  Future<void> _onClearRequested(
    SettingsClearRequested event,
    Emitter<SettingsState> emit,
  ) async {
    try {
      await _settingsRepository.clearSettings();
      emit(const SettingsLoaded());
    } catch (error) {
      emit(SettingsLoaded(errorMessage: error.toString()));
    }
  }
}
