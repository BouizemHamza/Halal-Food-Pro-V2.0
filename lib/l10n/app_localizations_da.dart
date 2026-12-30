// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class AppLocalizationsDa extends AppLocalizations {
  AppLocalizationsDa([String locale = 'da']) : super(locale);

  @override
  String get verse =>
      'I, som tror! Spis af de gode ting, som Vi har forsørget jer med, og vær taknemmelige over for Allah, hvis det er Ham, I tilbeder';

  @override
  String get verseNum => '[Al-Baqarah: 172]';

  @override
  String get halalFood => 'Halal Food Pro';

  @override
  String get step1 => 'Scan produktets stregkode';

  @override
  String get step2 => 'Tjek produktets status';

  @override
  String get step3 => 'Søg efter tilsætningsstoffer for at tjekke deres status';

  @override
  String get isItHalal => 'Halal?';

  @override
  String get isItMushbooh => 'Mushbooh?';

  @override
  String get isItHaram => 'Haram?';

  @override
  String get start => 'Start';

  @override
  String get scanBarcode => 'Scan stregkoden';

  @override
  String get enterBarcode => 'Indtast stregkoden';

  @override
  String get orElse => 'Eller indtast stregkoden manuelt';

  @override
  String get barcodeScanning => 'Stregkodescanning';

  @override
  String get scanning => 'Scanner...';

  @override
  String get noResult => 'Intet resultat';

  @override
  String get sorry => 'Vi beklager';

  @override
  String get productNotFound => 'Vi kunne ikke finde et produkt';

  @override
  String get ingredientsNotFound => 'Produktet har ingen ingrediensdata';

  @override
  String get reason => 'Årsagen kan være:';

  @override
  String get reason1 =>
      '1. Der gik noget galt under scanning eller indtastning af stregkoden.';

  @override
  String get reason2 => '2. Produktet findes ikke i databasen.';

  @override
  String get reason3 =>
      '3. Der kan være et midlertidigt problem med databaseserveren.';

  @override
  String get reason4 =>
      '4. Der kan være et problem med din internetforbindelse.';

  @override
  String get tryAgain => 'Prøv igen';

  @override
  String get or => 'Eller';

  @override
  String get takeIngredientsPicture => 'Tag billede af ingredienser';

  @override
  String get ingredientsImagePreview => 'Forhåndsvisning af ingrediensbillede';

  @override
  String get ingredientsLang => 'Ingrediensernes sprog:';

  @override
  String get enterProductName => 'Indtast produktnavn';

  @override
  String get productNameError => 'Produktnavnet må ikke være tomt!';

  @override
  String get cropImage => 'Beskær billede';

  @override
  String get uploadIngredientsImage => 'Upload ingrediensbillede';

  @override
  String get error => 'Fejl';

  @override
  String get errorOccurred =>
      'Der opstod en fejl under upload af billedet. Prøv igen senere.';

  @override
  String get confirmIngredients => 'Bekræft ingredienser';

  @override
  String get save => 'Gem';

  @override
  String get ingredientsTextError => 'Ingredienser må ikke være tomme!';

  @override
  String get searchAdditives => 'Søg efter tilsætningsstoffer med E-nummer...';

  @override
  String get additiveNotFound => 'Tilsætningsstoffet blev ikke fundet';

  @override
  String get halal => 'Halal';

  @override
  String get mushbooh => 'Mushbooh';

  @override
  String get haram => 'Haram';

  @override
  String get productAdditives => 'Produktets tilsætningsstoffer';

  @override
  String get productIngredients => 'Produktets ingredienser';

  @override
  String get productFetchError => 'Noget gik galt. Prøv igen senere.';

  @override
  String get aboutApp => 'Om appen';

  @override
  String get explanation => 'Forklarende titler';

  @override
  String get howToUse => 'Sådan bruges appen';

  @override
  String get usagePolicy => 'Brugspolitik';

  @override
  String get donate => 'Støt os';

  @override
  String get thanksForSupporting => 'Tak fordi du støtter os';

  @override
  String get donateWithPaypal => 'Donér med PayPal';

  @override
  String get share => 'Del “Halal Food Pro” med andre';
}
