part of 'app_bloc.dart';

abstract class AppEvent extends Equatable {
  const AppEvent();

  const factory AppEvent.appThemeToggled({required ThemeMode themeMode}) =
      _AppThemeToggled;

  const factory AppEvent.appBottomNavIndexUpdated({required int index}) =
      _AppBottomNavIndexUpdated;

  @override
  List<Object> get props => [];
}

class _AppThemeToggled extends AppEvent {
  final ThemeMode themeMode;

  const _AppThemeToggled({required this.themeMode});

  @override
  List<Object> get props => [themeMode];
}

class _AppBottomNavIndexUpdated extends AppEvent {
  final int index;

  const _AppBottomNavIndexUpdated({required this.index});

  @override
  List<Object> get props => [index];
}
