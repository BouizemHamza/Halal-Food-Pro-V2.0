// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get verse =>
      'O les croyants! Mangez des (nourritures) licites que Nous vous avons attribuées. Et remerciez Allah, si c\'est Lui que vous adorez';

  @override
  String get verseNum => '[Al-Baqarah: 172]';

  @override
  String get halalFood => 'Halal Food Pro';

  @override
  String get step1 => 'Scanner le code-barres du produit';

  @override
  String get step2 => 'Vérifier l\'état du produit';

  @override
  String get step3 =>
      'Recherche d\'additifs alimentaires pour vérifier leur statut';

  @override
  String get isItHalal => 'Halal?';

  @override
  String get isItMushbooh => 'Mushbooh?';

  @override
  String get isItHaram => 'Haram?';

  @override
  String get start => 'Commencer';

  @override
  String get scanBarcode => 'Scanner le code-barres';

  @override
  String get enterBarcode => 'Saisir le code-barres';

  @override
  String get orElse => 'Ou saisissez le code-barres manuellement';

  @override
  String get barcodeScanning => 'Scanner de code-barres';

  @override
  String get scanning => 'Scanner...';

  @override
  String get noResult => 'Pas de résultat';

  @override
  String get sorry => 'Nous nous excusons';

  @override
  String get productNotFound => 'Nous n\'avons pas trouvé de produit';

  @override
  String get ingredientsNotFound =>
      'Le produit n\'a pas de données sur les ingrédients';

  @override
  String get reason => 'La raison pourrait en être :';

  @override
  String get reason1 =>
      '1. Un problème s\'est produit lors de la scannérisation ou de l\'écriture du code-barres.';

  @override
  String get reason2 =>
      '2. Le produit n\'est pas disponible dans la base de données.';

  @override
  String get reason3 =>
      '3. Il se peut qu\'il y ait un problème temporaire avec le serveur de base de données.';

  @override
  String get reason4 =>
      '4. Il se peut qu\'il y ait un problème avec votre connexion internet.';

  @override
  String get tryAgain => 'Réessayer';

  @override
  String get or => 'Ou';

  @override
  String get takeIngredientsPicture => 'Prendre une photo des ingrédients';

  @override
  String get ingredientsImagePreview => 'Aperçu de l\'image des ingrédients';

  @override
  String get ingredientsLang => 'Langue des ingrédients :';

  @override
  String get enterProductName => 'Saisir le nom du produit...';

  @override
  String get productNameError => 'Le nom du produit ne peut pas être vide !';

  @override
  String get cropImage => 'Recadrage de l\'image';

  @override
  String get uploadIngredientsImage => 'Téléverser l\'image des ingrédients';

  @override
  String get error => 'Erreur';

  @override
  String get errorOccurred =>
      'Une erreur s\'est produite lors du téléversement de l\'image, veuillez réessayer plus tard.';

  @override
  String get confirmIngredients => 'Confirmer les ingrédients';

  @override
  String get save => 'Sauvegarde';

  @override
  String get ingredientsTextError =>
      'Les ingrédients ne peuvent pas être vides !';

  @override
  String get searchAdditives => 'Recherche d\'additifs par numéro E...';

  @override
  String get additiveNotFound => 'L\'additif n\'a pas pu être trouvé';

  @override
  String get halal => 'Halal';

  @override
  String get mushbooh => 'Mushbooh';

  @override
  String get haram => 'Haram';

  @override
  String get productAdditives => 'Additifs de produit';

  @override
  String get productIngredients => 'Ingrédients du produit';

  @override
  String get productFetchError =>
      'Un problème s\'est produit, veuillez réessayer plus tard.';

  @override
  String get aboutApp => 'À propos de l\'application';

  @override
  String get explanation => 'Titres explicatifs';

  @override
  String get howToUse => 'Comment l\'utiliser';

  @override
  String get usagePolicy => 'Politique d\'utilisation';

  @override
  String get donate => 'Soutenez-nous';

  @override
  String get thanksForSupporting => 'Merci de nous soutenir';

  @override
  String get donateWithPaypal => 'Donner avec Paypal';

  @override
  String get share => 'Partager « Halal Food Pro » avec d\'autres';
}
