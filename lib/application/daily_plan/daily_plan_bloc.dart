import 'package:chef_ai/domain/repositories/daily_plan_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'daily_plan_event.dart';
import 'daily_plan_state.dart';

class DailyPlanBloc extends Bloc<DailyPlanEvent, DailyPlanState> {
  DailyPlanBloc({required DailyPlanRepository dailyPlanRepository})
      : _dailyPlanRepository = dailyPlanRepository,
        super(const DailyPlanInitial()) {
    on<DailyPlanStarted>(_onStarted);
    on<DailyPlanGenerateRequested>(_onGenerateRequested);
    on<DailyPlanSaveRequested>(_onSaveRequested);
    on<DailyPlanRegenerateRequested>(_onRegenerateRequested);
    on<DailyPlanReset>(_onReset);
    on<DailyPlanErrorDismissed>(_onErrorDismissed);
  }

  final DailyPlanRepository _dailyPlanRepository;

  Future<void> _onStarted(
    DailyPlanStarted event,
    Emitter<DailyPlanState> emit,
  ) async {
    final stored = await _dailyPlanRepository.loadSavedPlan();
    if (stored == null) {
      emit(const DailyPlanLoaded());
      return;
    }

    emit(
      DailyPlanLoaded(
        savedPlan: stored.plan,
        savedInput: stored.input,
      ),
    );
  }

  Future<void> _onGenerateRequested(
    DailyPlanGenerateRequested event,
    Emitter<DailyPlanState> emit,
  ) async {
    emit(DailyPlanLoading(event.input));

    final result = await _dailyPlanRepository.generateDailyPlan(event.input);
    final base = _baseLoadedState;

    result.fold(
      (failure) => emit(
        DailyPlanError(
          message: failure.message,
          fallback: base,
        ),
      ),
      (plan) => emit(
        base.copyWith(
          currentPlan: plan,
          currentInput: event.input,
        ),
      ),
    );
  }

  Future<void> _onSaveRequested(
    DailyPlanSaveRequested event,
    Emitter<DailyPlanState> emit,
  ) async {
    final loaded = state;
    if (loaded is! DailyPlanLoaded ||
        loaded.currentPlan == null ||
        loaded.currentInput == null) {
      return;
    }

    await _dailyPlanRepository.saveDailyPlan(
      loaded.currentPlan!,
      loaded.currentInput!,
    );

    emit(
      loaded.copyWith(
        savedPlan: loaded.currentPlan,
        savedInput: loaded.currentInput,
        clearCurrentPlan: true,
      ),
    );
  }

  Future<void> _onRegenerateRequested(
    DailyPlanRegenerateRequested event,
    Emitter<DailyPlanState> emit,
  ) async {
    final loaded = state;
    if (loaded is! DailyPlanLoaded) return;

    final input = loaded.currentInput ?? loaded.savedInput;
    if (input == null) return;

    add(DailyPlanGenerateRequested(input));
  }

  Future<void> _onReset(
    DailyPlanReset event,
    Emitter<DailyPlanState> emit,
  ) async {
    final loaded = state;
    if (loaded is DailyPlanLoaded) {
      emit(loaded.copyWith(clearCurrentPlan: true));
      return;
    }

    if (loaded is DailyPlanError) {
      emit(loaded.fallback);
      return;
    }

    emit(const DailyPlanLoaded());
  }

  void _onErrorDismissed(
    DailyPlanErrorDismissed event,
    Emitter<DailyPlanState> emit,
  ) {
    final current = state;
    if (current is DailyPlanError) {
      emit(current.fallback);
    }
  }

  DailyPlanLoaded get _baseLoadedState {
    final current = state;
    if (current is DailyPlanLoaded) return current;
    if (current is DailyPlanError) return current.fallback;
    return const DailyPlanLoaded();
  }
}
