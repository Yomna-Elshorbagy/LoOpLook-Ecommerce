import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import '../../data/datasource/storage_local_data_source.dart';

//==> state manger to control the state
class LocalizationCubit extends Cubit<Locale> {
  //==> refrance in the file of storage so can use here
  final StorageLocalDataSource storage;

  // ===> default locale value if not exist
  static Locale defaultLocale = Locale('en');

  //==> constructor receive the storage object
  LocalizationCubit(this.storage) : super(defaultLocale);

  //==> read the saved language code
  Future<void> loadLocale() async {
    try {
      //==> if there is saved language upload the cubit and if not fallback to default
      final code = await storage.getSavedLocaleCode();
      if (code != null && code.isNotEmpty) {
        emit(Locale(code));
      } else {
        emit(defaultLocale);
      }
    } catch (_) {
      emit(defaultLocale);
    }
  }
  //==> toggling between languages
  Future<void> toggleLanguage() async {
    final currentCode = state.languageCode;
    final newCode = currentCode == 'en' ? 'ar' : 'en';
    await storage.saveLocaleCode(newCode); //==> save the new language in shared prefrences
    emit(Locale(newCode));  //==> to update ui
  }
}
