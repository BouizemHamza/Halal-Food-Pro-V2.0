import 'package:halal_food/db/database_helper.dart';
import 'package:halal_food/l10n/app_languages.dart';
import 'package:halal_food/l10n/localized_pages_data.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'result_provider.g.dart';

@riverpod
Future<Map<String, dynamic>> product(
  ProductRef ref,
  String barcode,
  String langCode,
) async {
  if (barcode.length < 8) {
    throw Exception('Barcode is wrong!');
  }

  final Map<String, OpenFoodFactsLanguage> language = AppLanguages.offByCode;
  final OpenFoodFactsLanguage? selectedOffLang = language[langCode];

  ProductQueryConfiguration config = ProductQueryConfiguration(
    barcode,
    version: ProductQueryVersion.v3,
    languages: [
      if (selectedOffLang != null) selectedOffLang,
      OpenFoodFactsLanguage.ENGLISH,
    ],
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
  );

  if (result.status == ProductResultV3.statusFailure || result.product == null) {
    throw 1;
  }

  final product = result.product!;
  String? productName = selectedOffLang != null
      ? (product.productNameInLanguages?[selectedOffLang])
      : null;
  productName = productName == null || productName.isEmpty
      ? product.productName
      : productName;

  if (product.ingredientsTextInLanguages == null &&
      product.ingredientsText == null) {
    throw 2;
  }

  String? ingredientsText = selectedOffLang != null
      ? (product.ingredientsTextInLanguages?[selectedOffLang])
      : null;
  ingredientsText = ingredientsText == null || ingredientsText.isEmpty
      ? product.ingredientsText
      : ingredientsText;
  List<Map<String, dynamic>> additives = [];
  List<Map<String, dynamic>> ingredients = [];
  List<int> additivesStatus = [];
  List<int> ingredientsStatus = [];
  bool halalLabel = false;
  bool veganLabel = false;

  if (product.labelsTags != null) {
    halalLabel = product.labelsTags!.contains('en:halal');
    veganLabel = product.labelsTags!.contains('en:vegetarian');
  }

  int productStatus = 0;

  for (String eNumber in product.additives?.names ?? const <String>[]) {
    AdditiveData? additive = await DBHelper().getAdditiveByENumber(eNumber);

    if (additive != null) {
      additives.add({
        'e_number': additive.eNumber,
        'description': Map<String, dynamic>.from(additive.description),
        'status': additive.status,
      });

      additivesStatus.add(additive.status);
    } else {
      additives.add({
        'e_number': eNumber,
        'description': Map<String, dynamic>.from(kUnknownStatusByLang),
        'status': 0,
      });
    }
  }

  for (var tag in product.ingredientsTags ?? const <String>[]) {
    if (tag.startsWith('en:')) {
      IngredientData? ingredient =
          await DBHelper().getIngredientByTag(tag.replaceFirst('en:', ''));

      if (ingredient != null) {
        ingredients.add({
          'name': Map<String, dynamic>.from(ingredient.name),
          'description': Map<String, dynamic>.from(ingredient.description),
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
    'title': productName ?? '',
    'image': product.imageFrontSmallUrl,
    'ingredients': ingredientsText ?? '',
    'additives_list': additives,
    'ingredients_list': ingredients,
    'halal_label': halalLabel,
    'vegan_label': veganLabel,
  };
}
