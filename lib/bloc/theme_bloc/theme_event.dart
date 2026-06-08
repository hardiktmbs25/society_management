part of 'theme_bloc.dart';

@immutable
sealed class ThemeEvent extends Equatable {
  @override
  List<Object> get props => [];
}
class LoadThemeEvent extends ThemeEvent {}
class ToggleThemeEvent extends ThemeEvent {
  final bool isDark;
  ToggleThemeEvent(this.isDark);
  @override
  List<Object> get props => [isDark];
}
