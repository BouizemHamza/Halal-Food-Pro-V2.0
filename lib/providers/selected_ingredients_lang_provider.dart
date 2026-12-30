import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:halal_food/providers/locale_notifier.dart';

part 'selected_ingredients_lang_provider.g.dart';

@riverpod
class SelectedIngredientsLang extends _$SelectedIngredientsLang {
  
  @override
  String? build() {
    final locale = ref.watch(localeNotifierProvider);
    final languages = {
      'en': 'English',
      'de': 'Deutsch',
      'fr': 'Français',
      'es': 'Español',
      'ar': 'العربية',
    };

    if (languages.containsKey(locale.languageCode)) {
      return languages[locale.languageCode];
    } else {
      return 'English';
    }
  }

  void setLanguage(String newLang) {
    state = newLang;
  }
}