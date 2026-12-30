import 'package:halal_food/l10n/app_languages.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:halal_food/providers/locale_notifier.dart';

part 'selected_ingredients_lang_provider.g.dart';

@riverpod
class SelectedIngredientsLang extends _$SelectedIngredientsLang {
  @override
  String? build() {
    final locale = ref.watch(localeNotifierProvider);
    return AppLanguages.nameForCode(locale.languageCode);
  }

  void setLanguage(String newLang) {
    state = newLang;
  }
}
