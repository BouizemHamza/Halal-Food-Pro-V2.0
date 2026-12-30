import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'dart:io';

part 'upload_ingredients_provider.g.dart';


@riverpod
Future<String?> uploadIngredients(UploadIngredientsRef ref, String barcode, String lang, File image, dynamic productName) async {
  User halalFoodAuth = const User(userId: "halal-food", password: "2YVZ!rNkrX6TJwS");

  final Map<String, OpenFoodFactsLanguage> languages = {
    'English': OpenFoodFactsLanguage.ENGLISH,
    'Deutsch': OpenFoodFactsLanguage.GERMAN,
    'Français': OpenFoodFactsLanguage.FRENCH,
    'Español': OpenFoodFactsLanguage.SPANISH,
    'العربية': OpenFoodFactsLanguage.ARABIC,
  };

  if (productName != null) {
    Status result = await OpenFoodAPIClient.saveProduct(
      halalFoodAuth,
      Product(
        barcode: barcode,
        productNameInLanguages: {languages[lang]!: productName},
      ),
      //uriHelper: const UriProductHelper(domain: "openfoodfacts.net", isTestMode: true),
    );

    if (result.status != 1) {
      throw Exception('product could not be added: ${result.error}');
    }
  }
  
  Status result = await OpenFoodAPIClient.addProductImage(
    halalFoodAuth,
    SendImage(
      barcode: barcode,
      lang: languages[lang],
      imageField: ImageField.INGREDIENTS,
      imageUri: Uri.parse(image.path),
    ),
    //uriHelper: const UriProductHelper(domain: "openfoodfacts.net", isTestMode: true),
  );


  if (result.status != 'status ok') {
    throw Exception('Adding image failed');
  }
    
  OcrIngredientsResult ocrResponse = await OpenFoodAPIClient.extractIngredients(
    halalFoodAuth,
    barcode,
    languages[lang]!,
    //uriHelper: const UriProductHelper(domain: "openfoodfacts.net", isTestMode: true),
  );

  if (ocrResponse.status != 0 || ocrResponse.ingredientsTextFromImage!.isEmpty) {
    throw Exception("Ingredients text can't be extracted.");
  } else {
    return ocrResponse.ingredientsTextFromImage;
  }
}