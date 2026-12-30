import 'package:flutter/material.dart';
import 'package:halal_food/l10n/app_languages.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:get_storage/get_storage.dart';

part 'locale_notifier.g.dart';

@riverpod
class LocaleNotifier extends _$LocaleNotifier {
  @override
  Locale build() {
    final String candidate = GetStorage().read('locale') ??
        WidgetsBinding.instance.platformDispatcher.locale.languageCode;
    return Locale(AppLanguages.isSupported(candidate) ? candidate : 'en');
  }

  void setLocale(Locale locale) {
    state = locale;
  }
}
