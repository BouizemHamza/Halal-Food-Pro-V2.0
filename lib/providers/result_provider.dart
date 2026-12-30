import 'package:halal_food/db/database_helper.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'result_provider.g.dart';


@riverpod
Future<Map<String, dynamic>> product(ProductRef ref, String barcode, String langCode) async {
  if (barcode.length < 8) {
    throw Exception('Barcode is wrong!');
  }

  final Map<String, OpenFoodFactsLanguage> language = {
    'en': OpenFoodFactsLanguage.ENGLISH,
    'de': OpenFoodFactsLanguage.GERMAN,
    'fr': OpenFoodFactsLanguage.FRENCH,
    'es': OpenFoodFactsLanguage.SPANISH,
    'ar': OpenFoodFactsLanguage.ARABIC,
  };

  ProductQueryConfiguration config = ProductQueryConfiguration(
    barcode,
    version: ProductQueryVersion.v3,
    languages: language.values.toList(),
    fields: [
      ProductField.NAME,
      ProductField.NAME_IN_LANGUAGES,
      ProductField.IMAGE_FRONT_SMALL_URL,
      ProductField.INGREDIENTS_TEXT,
      ProductField.INGREDIENTS_TEXT_IN_LANGUAGES,
      ProductField.ADDITIVES,
      ProductField.INGREDIENTS_TAGS,
      ProductField.LABELS_TAGS,
    ],
  );

  ProductResultV3 result = await OpenFoodAPIClient.getProductV3(
    config,
    //uriHelper: const UriProductHelper(domain: "openfoodfacts.net", isTestMode: true)
  );

  if (result.status == ProductResultV3.statusFailure) {
    throw 1;
  }

  String? productName = result.product!.productNameInLanguages![language[langCode]];
  productName = productName == null || productName.isEmpty ? result.product!.productName : productName;

  if (result.product!.ingredientsTextInLanguages == null && result.product!.ingredientsText == null) {
    throw 2;
  }

  String? ingredientsText = result.product!.ingredientsTextInLanguages![language[langCode]];
  ingredientsText = ingredientsText == null || ingredientsText.isEmpty ? result.product!.ingredientsText : ingredientsText;
  List<Map<String, dynamic>> additives = [];
  List<Map<String, dynamic>> ingredients = [];
  List additivesStatus = [];
  List ingredientsStatus = [];
  bool halalLabel = false;
  bool veganLabel = false;

  if (result.product!.labelsTags != null) {
    halalLabel = result.product!.labelsTags!.contains('en:halal');
    veganLabel = result.product!.labelsTags!.contains('en:vegetarian');
  }

  int productStatus = 0;
  
  for (String eNumber in result.product!.additives!.names) {
    AdditiveData? additive = await DBHelper().getAdditiveByENumber(eNumber);

    if (additive != null) {
      additives.add({
        'e_number': additive.eNumber,
        'description': {
          'en': additive.description['en'],
          'de': additive.description['de'],
          'fr': additive.description['fr'],
          'es': additive.description['es'],
          'ar': additive.description['ar'],
        },
        'status': additive.status,
      });

      additivesStatus.add(additive.status);
    } else {
      additives.add({
        'e_number': eNumber,
        'description': {
          'en': 'Status unknown',
          'de': 'Status unbekannt',
          'fr': 'Statut inconnu',
          'es': 'Estado desconocido',
          'ar': 'الحالة غير معروفة',
        },
        'status': 0,
      });
    }
  }

  for (var tag in result.product!.ingredientsTags!) {
    if (tag.startsWith('en:')) {
      IngredientData? ingredient = await DBHelper().getIngredientByTag(tag.replaceFirst('en:', ''));

      if (ingredient != null) {
        ingredients.add({
          'name': {
            'en': ingredient.name['en'],
            'de': ingredient.name['de'],
            'fr': ingredient.name['fr'],
            'es': ingredient.name['es'],
            'ar': ingredient.name['ar'],
          },
          'description': {
            'en': ingredient.description['en'],
            'de': ingredient.description['de'],
            'fr': ingredient.description['fr'],
            'es': ingredient.description['es'],
            'ar': ingredient.description['ar'],
          },
          'status': ingredient.status,
        });

        ingredientsStatus.add(ingredient.status);
      }
    }
  }

  if (halalLabel) {
    productStatus = 1;
  } else if (additivesStatus.contains(2) || ingredientsStatus.contains(2)) {
    productStatus = 2;
  } else if (additivesStatus.contains(3) || ingredientsStatus.contains(3)) {
    productStatus = 3;
  } else {
    productStatus = 1;
  }

  return {
    'status': productStatus,
    'title': productName,
    'image': result.product!.imageFrontSmallUrl,
    'ingredients': ingredientsText,
    'additives_list': additives,
    'ingredients_list': ingredients,
    'halal_label': halalLabel,
    'vegan_label': veganLabel,
  };
}