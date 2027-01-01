import 'package:flutter/material.dart';
import 'package:openfoodfacts/openfoodfacts.dart';

class AppLanguage {
  const AppLanguage({
    required this.code,
    required this.countryCode,
    required this.name,
    required this.offLanguage,
  });

  final String code;
  final String countryCode;
  final String name;
  final OpenFoodFactsLanguage offLanguage;
}

class AppLanguages {
  AppLanguages._();

  static const List<AppLanguage> all = [
    AppLanguage(
      code: 'en',
      countryCode: 'GB',
      name: 'English',
      offLanguage: OpenFoodFactsLanguage.ENGLISH,
    ),
    AppLanguage(
      code: 'es',
      countryCode: 'ES',
      name: 'Español',
      offLanguage: OpenFoodFactsLanguage.SPANISH,
    ),
    AppLanguage(
      code: 'fr',
      countryCode: 'FR',
      name: 'Français',
      offLanguage: OpenFoodFactsLanguage.FRENCH,
    ),
    AppLanguage(
      code: 'de',
      countryCode: 'DE',
      name: 'Deutsch',
      offLanguage: OpenFoodFactsLanguage.GERMAN,
    ),
    AppLanguage(
      code: 'ar',
      countryCode: 'SA',
      name: 'العربية',
      offLanguage: OpenFoodFactsLanguage.ARABIC,
    ),
    AppLanguage(
      code: 'ja',
      countryCode: 'JP',
      name: '日本語',
      offLanguage: OpenFoodFactsLanguage.JAPANESE,
    ),
    AppLanguage(
      code: 'zh',
      countryCode: 'CN',
      name: '中文',
      offLanguage: OpenFoodFactsLanguage.CHINESE,
    ),
    AppLanguage(
      code: 'ru',
      countryCode: 'RU',
      name: 'Русский',
      offLanguage: OpenFoodFactsLanguage.RUSSIAN,
    ),
    AppLanguage(
      code: 'it',
      countryCode: 'IT',
      name: 'Italiano',
      offLanguage: OpenFoodFactsLanguage.ITALIAN,
    ),
    AppLanguage(
      code: 'nl',
      countryCode: 'NL',
      name: 'Nederlands',
      offLanguage: OpenFoodFactsLanguage.DUTCH,
    ),
    AppLanguage(
      code: 'pt',
      countryCode: 'PT',
      name: 'Português',
      offLanguage: OpenFoodFactsLanguage.PORTUGUESE,
    ),
    AppLanguage(
      code: 'sv',
      countryCode: 'SE',
      name: 'Svenska',
      offLanguage: OpenFoodFactsLanguage.SWEDISH,
    ),
    AppLanguage(
      code: 'da',
      countryCode: 'DK',
      name: 'Dansk',
      offLanguage: OpenFoodFactsLanguage.DANISH,
    ),
    AppLanguage(
      code: 'cs',
      countryCode: 'CZ',
      name: 'Čeština',
      offLanguage: OpenFoodFactsLanguage.CZECH,
    ),
    AppLanguage(
      code: 'pl',
      countryCode: 'PL',
      name: 'Polski',
      offLanguage: OpenFoodFactsLanguage.POLISH,
    ),
    AppLanguage(
      code: 'ko',
      countryCode: 'KR',
      name: '한국어',
      offLanguage: OpenFoodFactsLanguage.KOREAN,
    ),
    AppLanguage(
      code: 'id',
      countryCode: 'ID',
      name: 'Bahasa Indonesia',
      offLanguage: OpenFoodFactsLanguage.INDONESIAN,
    ),
    AppLanguage(
      code: 'ms',
      countryCode: 'MY',
      name: 'Bahasa Melayu',
      offLanguage: OpenFoodFactsLanguage.MALAY,
    ),
  ];

  static final List<Locale> supportedLocales =
      all.map((lang) => Locale(lang.code)).toList(growable: false);

  static final List<String> codes =
      all.map((lang) => lang.code).toList(growable: false);

  static final List<String> names =
      all.map((lang) => lang.name).toList(growable: false);

  static final Map<String, OpenFoodFactsLanguage> offByCode = {
    for (final lang in all) lang.code: lang.offLanguage,
  };

  static final Map<String, OpenFoodFactsLanguage> offByName = {
    for (final lang in all) lang.name: lang.offLanguage,
  };

  static String nameForCode(String code) {
    for (final lang in all) {
      if (lang.code == code) return lang.name;
    }
    return 'English';
  }

  static bool isSupported(String code) =>
      all.any((lang) => lang.code == code);
}
