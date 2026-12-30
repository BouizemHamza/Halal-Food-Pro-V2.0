// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get verse =>
      'O you who have believed, eat from the good things which We have provided for you and be grateful to Allah if it is [indeed] Him that you worship';

  @override
  String get verseNum => '[Al-Baqarah: 172]';

  @override
  String get halalFood => 'Halal Food Pro';

  @override
  String get step1 => 'Scan the product barcode';

  @override
  String get step2 => 'Check the product status';

  @override
  String get step3 => 'Search food additives to check their status';

  @override
  String get isItHalal => 'Halal?';

  @override
  String get isItMushbooh => 'Mushbooh?';

  @override
  String get isItHaram => 'Haram?';

  @override
  String get start => 'Start';

  @override
  String get scanBarcode => 'Scan the barcode';

  @override
  String get enterBarcode => 'Enter the barcode';

  @override
  String get orElse => 'Or enter the barcode manually';

  @override
  String get barcodeScanning => 'Barcode scanning';

  @override
  String get scanning => 'Scanning...';

  @override
  String get noResult => 'No result';

  @override
  String get sorry => 'We apologize';

  @override
  String get productNotFound => 'We could not find a product';

  @override
  String get ingredientsNotFound =>
      'The product does not have ingredients data';

  @override
  String get reason => 'The reason could be:';

  @override
  String get reason1 =>
      '1. Something went wrong while scanning or writing the barcode.';

  @override
  String get reason2 => '2. The product is not available in the database.';

  @override
  String get reason3 =>
      '3. There may be a temporary issue with the database server.';

  @override
  String get reason4 =>
      '4. There may be an issue with your internet connection.';

  @override
  String get tryAgain => 'Try again';

  @override
  String get or => 'Or';

  @override
  String get takeIngredientsPicture => 'Take picture of ingredients';

  @override
  String get ingredientsImagePreview => 'Ingredients image preview';

  @override
  String get ingredientsLang => 'Ingredients language:';

  @override
  String get enterProductName => 'Enter product name';

  @override
  String get productNameError => 'Product name cannot be empty!';

  @override
  String get cropImage => 'Image cropping';

  @override
  String get uploadIngredientsImage => 'Upload ingredients image';

  @override
  String get error => 'Error';

  @override
  String get errorOccurred =>
      'An error occurred while uploading the image, please try again later.';

  @override
  String get confirmIngredients => 'Confirm ingredients';

  @override
  String get save => 'Save';

  @override
  String get ingredientsTextError => 'Ingredients cannot be empty!';

  @override
  String get searchAdditives => 'Search additives by E Number...';

  @override
  String get additiveNotFound => 'Additive could not be found';

  @override
  String get halal => 'Halal';

  @override
  String get mushbooh => 'Mushbooh';

  @override
  String get haram => 'Haram';

  @override
  String get productAdditives => 'Product Additives';

  @override
  String get productIngredients => 'Product Ingredients';

  @override
  String get productFetchError =>
      'Something went wrong, please try again later.';

  @override
  String get aboutApp => 'About the app';

  @override
  String get explanation => 'Explanatory titles';

  @override
  String get howToUse => 'How to use';

  @override
  String get usagePolicy => 'Usage Policy';

  @override
  String get donate => 'Support us';

  @override
  String get thanksForSupporting => 'Thank you for supporting us';

  @override
  String get donateWithPaypal => 'Donate with Paypal';

  @override
  String get share => 'Share “Halal Food Pro” with others';
}
