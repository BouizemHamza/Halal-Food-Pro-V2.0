// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String get verse =>
      'Vy, kteří věříte! Jezte z dobrých věcí, které jsme vám uštědřili, a buďte vděční Alláhovi, jestliže opravdu jen Jeho uctíváte';

  @override
  String get verseNum => '[Al-Baqara: 172]';

  @override
  String get halalFood => 'Halal Food Pro';

  @override
  String get step1 => 'Naskenujte čárový kód produktu';

  @override
  String get step2 => 'Zkontrolujte stav produktu';

  @override
  String get step3 => 'Vyhledejte potravinářská aditiva a ověřte jejich stav';

  @override
  String get isItHalal => 'Halal?';

  @override
  String get isItMushbooh => 'Mushbooh?';

  @override
  String get isItHaram => 'Haram?';

  @override
  String get start => 'Začít';

  @override
  String get scanBarcode => 'Naskenovat čárový kód';

  @override
  String get enterBarcode => 'Zadejte čárový kód';

  @override
  String get orElse => 'Nebo zadejte čárový kód ručně';

  @override
  String get barcodeScanning => 'Skenování čárového kódu';

  @override
  String get scanning => 'Skenování...';

  @override
  String get noResult => 'Žádný výsledek';

  @override
  String get sorry => 'Omlouváme se';

  @override
  String get productNotFound => 'Produkt se nepodařilo najít';

  @override
  String get ingredientsNotFound => 'Produkt neobsahuje údaje o složení';

  @override
  String get reason => 'Příčinou může být:';

  @override
  String get reason1 =>
      '1. Při skenování nebo zadávání čárového kódu došlo k chybě.';

  @override
  String get reason2 => '2. Produkt není v databázi k dispozici.';

  @override
  String get reason3 => '3. Na databázovém serveru může být dočasný problém.';

  @override
  String get reason4 => '4. Může být problém s vaším připojením k internetu.';

  @override
  String get tryAgain => 'Zkusit znovu';

  @override
  String get or => 'Nebo';

  @override
  String get takeIngredientsPicture => 'Vyfotit složení';

  @override
  String get ingredientsImagePreview => 'Náhled obrázku složení';

  @override
  String get ingredientsLang => 'Jazyk složení:';

  @override
  String get enterProductName => 'Zadejte název produktu';

  @override
  String get productNameError => 'Název produktu nesmí být prázdný!';

  @override
  String get cropImage => 'Oříznutí obrázku';

  @override
  String get uploadIngredientsImage => 'Nahrát obrázek složení';

  @override
  String get error => 'Chyba';

  @override
  String get errorOccurred =>
      'Při nahrávání obrázku došlo k chybě, zkuste to prosím později.';

  @override
  String get confirmIngredients => 'Potvrdit složení';

  @override
  String get save => 'Uložit';

  @override
  String get ingredientsTextError => 'Složení nesmí být prázdné!';

  @override
  String get searchAdditives => 'Hledat aditiva podle E čísla...';

  @override
  String get additiveNotFound => 'Aditivum se nepodařilo najít';

  @override
  String get halal => 'Halal';

  @override
  String get mushbooh => 'Mushbooh';

  @override
  String get haram => 'Haram';

  @override
  String get productAdditives => 'Aditiva v produktu';

  @override
  String get productIngredients => 'Složení produktu';

  @override
  String get productFetchError => 'Něco se pokazilo, zkuste to prosím později.';

  @override
  String get aboutApp => 'O aplikaci';

  @override
  String get explanation => 'Vysvětlivky';

  @override
  String get howToUse => 'Jak aplikaci používat';

  @override
  String get usagePolicy => 'Zásady používání';

  @override
  String get donate => 'Podpořte nás';

  @override
  String get thanksForSupporting => 'Děkujeme za vaši podporu';

  @override
  String get donateWithPaypal => 'Přispět přes PayPal';

  @override
  String get share => 'Sdílejte „Halal Food Pro“ s ostatními';
}
