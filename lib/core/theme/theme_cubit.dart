import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../storage/local_storage.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit() : super(_loadTheme());

  static ThemeMode _loadTheme() {
    final box = LocalStorage.settingsBox;
    final isDark = box.get('is_dark_mode', defaultValue: false) as bool;
    return isDark ? ThemeMode.dark : ThemeMode.light;
  }

  void toggleTheme() {
    final isDark = state == ThemeMode.dark;
    final newMode = isDark ? ThemeMode.light : ThemeMode.dark;
    LocalStorage.settingsBox.put('is_dark_mode', !isDark);
    emit(newMode);
  }
}
