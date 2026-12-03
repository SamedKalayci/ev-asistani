import 'dart:ui';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String _kLocaleKey = 'selected_locale_code';

/// Aktif olarak kullanıcıya sunulan dil seçeneği modeli.
class AppSupportedLanguage {
  const AppSupportedLanguage({
    required this.code,
    required this.flag,
    required this.nativeName,
  });

  final String code;
  final String flag;
  final String nativeName;

  String get shortLabel => '$flag ${code.toUpperCase()}';
  String get displayLabel => '$flag $nativeName';
}

/// Uygulama genelinde dil tercihini yöneten provider.
final localeProvider = StateNotifierProvider<LocaleNotifier, Locale>((ref) {
  return LocaleNotifier();
});

class LocaleNotifier extends StateNotifier<Locale> {
  LocaleNotifier() : super(defaultLocaleForDevice()) {
    _initLocale();
  }

  /// Uygulamada aktif olarak gösterilen diller (Türkçe ve İngilizce).
  /// Diğer dillerin lokalizasyon dosyaları ileride yeniden etkinleştirilmek üzere korunur.
  static const List<AppSupportedLanguage> activeLanguages = [
    AppSupportedLanguage(code: 'tr', flag: '🇹🇷', nativeName: 'Türkçe'),
    AppSupportedLanguage(code: 'en', flag: '🇬🇧', nativeName: 'English'),
  ];

  static const List<String> supportedLanguages = ['tr', 'en'];

  static const List<Locale> supportedLocales = [
    Locale('tr'),
    Locale('en'),
  ];

  static Locale defaultLocaleForDevice() {
    try {
      final rawLocale = PlatformDispatcher.instance.locale;
      final deviceLanguageCode =
          rawLocale.languageCode.toLowerCase().split('_').first.split('-').first;
      if (deviceLanguageCode == 'tr') {
        return const Locale('tr');
      }
    } catch (_) {}
    return const Locale('en');
  }

  static AppSupportedLanguage languageForCode(String code) {
    final normalized = code.toLowerCase().split('_').first.split('-').first;
    return activeLanguages.firstWhere(
      (lang) => lang.code == normalized,
      orElse: () => activeLanguages.last,
    );
  }

  Future<void> _initLocale() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedCode = prefs.getString(_kLocaleKey)?.trim().toLowerCase();

      if (savedCode != null && supportedLanguages.contains(savedCode)) {
        state = Locale(savedCode);
      } else if (savedCode != null && savedCode.isNotEmpty) {
        // Önceden seçilmiş fakat artık pasif olan bir dil kodu İngilizceye geçirilir.
        state = const Locale('en');
        await prefs.setString(_kLocaleKey, 'en');
      } else {
        state = defaultLocaleForDevice();
      }
    } catch (_) {
      state = defaultLocaleForDevice();
    }
  }

  /// Dil tercihini günceller ve kalıcı olarak kaydeder.
  Future<void> setLocale(String languageCode) async {
    if (supportedLanguages.contains(languageCode)) {
      state = Locale(languageCode);
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(_kLocaleKey, languageCode);
      } catch (_) {}
    }
  }
}
