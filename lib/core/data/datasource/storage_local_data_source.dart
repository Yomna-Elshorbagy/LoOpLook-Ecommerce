//==> this for saving data on device
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';

//==> class for saving local data
class StorageLocalDataSource {
  //==> instance for storage
  final SharedPreferences prefs;
  //==> private constructor so cannot be used outside here
  StorageLocalDataSource._(this.prefs);
  //==> single global instance
  static late final StorageLocalDataSource instance;
  //==> here initialization of shared preferences
  static Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    instance = StorageLocalDataSource._(prefs);
  }
  //==> get shared preferences instance
  static SharedPreferences get prefsSync => instance.prefs;
  //==> here i will store values in shared preferences
  static const activeLocaleKey = 'ACTIVE_LOCALE';
  static const onboardingKey = 'ONBOARDING_DONE';
  static const themeModeKey = 'THEME_MODE';

  //==> for language saving
  Future<void> saveLocaleCode(String code) async {
    await prefsSync.setString(activeLocaleKey, code);
  }

  //==> to read stored language code
  Future<String?> getSavedLocaleCode() async {
    return prefsSync.getString(activeLocaleKey);
  }

  Future<void> setActiveLocale(Locale locale) async =>
      prefsSync.setString(activeLocaleKey, locale.languageCode);

  //==> return when on boarding completed
  bool get onboardingCompleted => prefsSync.getBool(onboardingKey) ?? false;
  Future<void> setOnboardingCompleted() async =>
      prefsSync.setBool(onboardingKey, true);
  //==> get theme values
  bool getThemeIsDark() {
    return prefsSync.getBool(themeModeKey) ?? false;
  }
  //==> save the mode
  Future<void> saveThemeIsDark(bool isDark) async {
    await prefsSync.setBool(themeModeKey, isDark);
  }
}
