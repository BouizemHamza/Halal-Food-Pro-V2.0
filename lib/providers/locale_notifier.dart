import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:get_storage/get_storage.dart';

part 'locale_notifier.g.dart';

@riverpod
class LocaleNotifier extends _$LocaleNotifier {
  @override
  Locale build() => Locale(GetStorage().read('locale') ?? WidgetsBinding.instance.platformDispatcher.locale.languageCode);

  void setLocale(Locale locale) {
    state = locale;
  }
}
