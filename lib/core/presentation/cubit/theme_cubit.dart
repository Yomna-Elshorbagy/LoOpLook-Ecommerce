import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/datasource/storage_local_data_source.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  //==> storage object to save the theme
  final StorageLocalDataSource storage;

  //==> initial state is that for the system
  ThemeCubit(this.storage) : super(ThemeMode.system);
  //==> read stored from shared prefrences
  void loadTheme() {
    final isDark = storage.getThemeIsDark();
    emit(isDark ? ThemeMode.dark : ThemeMode.light); //==> update ui
  }
  //==> switching between 2 themes
  void toggleTheme() {
    final newMode = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    storage.saveThemeIsDark(newMode == ThemeMode.dark);
    emit(newMode);
  }
}
