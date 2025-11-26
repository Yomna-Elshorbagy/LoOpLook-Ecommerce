//import local object
import 'dart:ui';

abstract class LocalizationState { Locale get locale; }

class LocalizationLoaded extends LocalizationState {
  final Locale _locale;
  //==> constructor receive the locals
  LocalizationLoaded(this._locale);
  @override
  //==> return the stored locals
  Locale get locale => _locale;
}
