part of 'app_bloc.dart';

class AppState extends Equatable {
  final ThemeMode themeMode;
  final int selectedBottomNavIndex;

  const AppState({
    this.themeMode = ThemeMode.system,
    this.selectedBottomNavIndex = 0,
  });

  AppState copyWith({ThemeMode? themeMode, int? selectedBottomNavIndex}) {
    return AppState(
      themeMode: themeMode ?? this.themeMode,
      selectedBottomNavIndex:
          selectedBottomNavIndex ?? this.selectedBottomNavIndex,
    );
  }

  @override
  List<Object> get props => [themeMode, selectedBottomNavIndex];
}
