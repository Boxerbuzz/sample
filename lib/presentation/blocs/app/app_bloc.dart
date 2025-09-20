import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'app_event.dart';
part 'app_state.dart';

class AppBloc extends Bloc<AppEvent, AppState> {
  AppBloc() : super(const AppState()) {
    on<_AppThemeToggled>(_onAppThemeToggled);
    on<_AppBottomNavIndexUpdated>(_onAppBottomNavIndexUpdated);
  }

  void _onAppThemeToggled(_AppThemeToggled event, Emitter<AppState> emit) {
    emit(state.copyWith(themeMode: event.themeMode));
  }

  void _onAppBottomNavIndexUpdated(
    _AppBottomNavIndexUpdated event,
    Emitter<AppState> emit,
  ) {
    emit(state.copyWith(selectedBottomNavIndex: event.index));
  }
}
