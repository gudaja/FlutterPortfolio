import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageProvider extends ChangeNotifier {
  LanguageProvider._(this._locale);

  static const _prefsKey = 'language';

  static const List<Locale> supportedLocales = [Locale('en'), Locale('pl')];

  Locale _locale;

  Locale get locale => _locale;

  /// Resolves the saved language, falling back to the browser/system locale,
  /// so the first frame is already rendered in the right language.
  static Future<LanguageProvider> load() async {
    String? saved;
    try {
      final prefs = await SharedPreferences.getInstance();
      saved = prefs.getString(_prefsKey);
    } catch (_) {
      // Storage can be unavailable (e.g. private mode); use the system locale.
    }
    final code =
        saved ?? WidgetsBinding.instance.platformDispatcher.locale.languageCode;
    return LanguageProvider._(Locale(code == 'pl' ? 'pl' : 'en'));
  }

  Future<void> toggle() =>
      changeLanguage(Locale(_locale.languageCode == 'pl' ? 'en' : 'pl'));

  Future<void> changeLanguage(Locale locale) async {
    if (_locale == locale) return;
    _locale = locale;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_prefsKey, locale.languageCode);
    } catch (_) {
      // Not persisting the choice is acceptable.
    }
  }
}
