import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:openfoodfacts/openfoodfacts.dart';

part 'save_ingredients_provider.g.dart';


@riverpod
class SaveIngredients extends _$SaveIngredients {
  @override
  FutureOr<void> build() {}

  Future<void> save(String barcode, String lang, String ingredients) async {
    state = const AsyncValue.loading();
    User halalFoodAuth = const User(userId: "halal-food", password: "2YVZ!rNkrX6TJwS");
    final Map<String, OpenFoodFactsLanguage> languages = {
      'English': OpenFoodFactsLanguage.ENGLISH,
      'Deutsch': OpenFoodFactsLanguage.GERMAN,
      'Français': OpenFoodFactsLanguage.FRENCH,
      'Español': OpenFoodFactsLanguage.SPANISH,
      'العربية': OpenFoodFactsLanguage.ARABIC,
    };

    try {
      await OpenFoodAPIClient.saveProduct(
        halalFoodAuth,
        Product(
          barcode: barcode,
          ingredientsTextInLanguages: {languages[lang]!: ingredients},
        ),
        //uriHelper: const UriProductHelper(domain: "openfoodfacts.net", isTestMode: true),
      );

      state = const AsyncValue.data(null);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }
}