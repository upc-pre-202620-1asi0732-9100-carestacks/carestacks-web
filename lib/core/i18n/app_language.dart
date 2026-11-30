import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Controlador de idioma de la app. Ligero, sin intl: solo 'es' o 'en'.
///
/// Expone un [ValueNotifier] global para que la UI se reconstruya al cambiar
/// de idioma sin recargar. El idioma se persiste con shared_preferences.
class AppLanguage extends ValueNotifier<String> {
  AppLanguage._() : super(defaultLanguage);

  /// Instancia única usada por toda la app.
  static final AppLanguage instance = AppLanguage._();

  static const String defaultLanguage = 'es';
  static const Set<String> supported = {'es', 'en'};
  static const String _prefsKey = 'app_language';

  /// Resuelve el idioma inicial. Prioridad:
  /// 1. `?lang=en` / `?lang=es` en la URL (y lo guarda).
  /// 2. El idioma persistido en una sesión anterior.
  /// 3. Español por defecto.
  ///
  /// [preferences] y [uri] se inyectan en tests; en producción usan los
  /// valores reales de la plataforma.
  Future<void> init({SharedPreferences? preferences, Uri? uri}) async {
    final prefs = preferences ?? await SharedPreferences.getInstance();
    final queryLang = (uri ?? Uri.base).queryParameters['lang'];

    if (queryLang != null && supported.contains(queryLang)) {
      value = queryLang;
      await prefs.setString(_prefsKey, queryLang);
      return;
    }

    final saved = prefs.getString(_prefsKey);
    value = (saved != null && supported.contains(saved))
        ? saved
        : defaultLanguage;
  }

  /// Cambia el idioma y lo persiste. No hace nada si el código no es soportado
  /// o ya es el actual.
  Future<void> setLanguage(String code) async {
    if (!supported.contains(code) || code == value) return;
    value = code;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefsKey, code);
  }

  bool get isSpanish => value == 'es';
  bool get isEnglish => value == 'en';
}
