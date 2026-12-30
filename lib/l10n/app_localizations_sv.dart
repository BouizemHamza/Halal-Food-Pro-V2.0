// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get verse =>
      'Ni som tror! Ät av de goda ting som Vi har skänkt er och var tacksamma mot Allah, om det verkligen är Honom ni dyrkar';

  @override
  String get verseNum => '[Al-Baqarah: 172]';

  @override
  String get halalFood => 'Halal Food Pro';

  @override
  String get step1 => 'Skanna produktens streckkod';

  @override
  String get step2 => 'Kontrollera produktens status';

  @override
  String get step3 =>
      'Sök efter livsmedelstillsatser för att kontrollera deras status';

  @override
  String get isItHalal => 'Halal?';

  @override
  String get isItMushbooh => 'Mushbooh?';

  @override
  String get isItHaram => 'Haram?';

  @override
  String get start => 'Starta';

  @override
  String get scanBarcode => 'Skanna streckkoden';

  @override
  String get enterBarcode => 'Ange streckkoden';

  @override
  String get orElse => 'Eller ange streckkoden manuellt';

  @override
  String get barcodeScanning => 'Streckkodsskanning';

  @override
  String get scanning => 'Skannar...';

  @override
  String get noResult => 'Inget resultat';

  @override
  String get sorry => 'Vi ber om ursäkt';

  @override
  String get productNotFound => 'Vi kunde inte hitta någon produkt';

  @override
  String get ingredientsNotFound => 'Produkten saknar ingrediensuppgifter';

  @override
  String get reason => 'Orsaken kan vara:';

  @override
  String get reason1 =>
      '1. Något gick fel när streckkoden skannades eller skrevs in.';

  @override
  String get reason2 => '2. Produkten finns inte i databasen.';

  @override
  String get reason3 =>
      '3. Det kan finnas ett tillfälligt problem med databasservern.';

  @override
  String get reason4 =>
      '4. Det kan finnas ett problem med din internetanslutning.';

  @override
  String get tryAgain => 'Försök igen';

  @override
  String get or => 'Eller';

  @override
  String get takeIngredientsPicture => 'Ta bild av ingredienserna';

  @override
  String get ingredientsImagePreview => 'Förhandsgranskning av ingrediensbild';

  @override
  String get ingredientsLang => 'Ingrediensernas språk:';

  @override
  String get enterProductName => 'Ange produktnamn';

  @override
  String get productNameError => 'Produktnamnet får inte vara tomt!';

  @override
  String get cropImage => 'Beskär bild';

  @override
  String get uploadIngredientsImage => 'Ladda upp ingrediensbild';

  @override
  String get error => 'Fel';

  @override
  String get errorOccurred =>
      'Ett fel uppstod vid uppladdning av bilden, försök igen senare.';

  @override
  String get confirmIngredients => 'Bekräfta ingredienser';

  @override
  String get save => 'Spara';

  @override
  String get ingredientsTextError => 'Ingredienserna får inte vara tomma!';

  @override
  String get searchAdditives => 'Sök tillsatser efter E-nummer...';

  @override
  String get additiveNotFound => 'Tillsatsen kunde inte hittas';

  @override
  String get halal => 'Halal';

  @override
  String get mushbooh => 'Mushbooh';

  @override
  String get haram => 'Haram';

  @override
  String get productAdditives => 'Produktens tillsatser';

  @override
  String get productIngredients => 'Produktens ingredienser';

  @override
  String get productFetchError => 'Något gick fel, försök igen senare.';

  @override
  String get aboutApp => 'Om appen';

  @override
  String get explanation => 'Förklarande titlar';

  @override
  String get howToUse => 'Så här använder du appen';

  @override
  String get usagePolicy => 'Användarpolicy';

  @override
  String get donate => 'Stöd oss';

  @override
  String get thanksForSupporting => 'Tack för att du stöder oss';

  @override
  String get donateWithPaypal => 'Donera med PayPal';

  @override
  String get share => 'Dela ”Halal Food Pro” med andra';
}
