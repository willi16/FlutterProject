import 'package:flutter/material.dart';
import 'package:all_games/l10n/app_localizations.dart';

class LocaleProvider extends ChangeNotifier {
  Locale _locale = const Locale('fr'); //langue par défaut

  Locale get locale => _locale;

  void setLocale(Locale locale) {
    if (!AppLocalizations.supportedLocales.contains(locale)) return;
    _locale = locale;
    notifyListeners(); //informe MaterialApp du changement
  }

  void clearLocale() {
    _locale = const Locale('fr');
    notifyListeners();
  }
}
