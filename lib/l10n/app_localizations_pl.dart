// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get verse =>
      'O wy, którzy wierzycie! Jedzcie dobre rzeczy, którymi was obdarzyliśmy, i dziękujcie Allahowi, jeśli to [rzeczywiście] Jego czcicie';

  @override
  String get verseNum => '[Al-Baqarah: 172]';

  @override
  String get halalFood => 'Halal Food Pro';

  @override
  String get step1 => 'Zeskanuj kod kreskowy produktu';

  @override
  String get step2 => 'Sprawdź status produktu';

  @override
  String get step3 => 'Wyszukaj dodatki do żywności, aby sprawdzić ich status';

  @override
  String get isItHalal => 'Halal?';

  @override
  String get isItMushbooh => 'Mushbooh?';

  @override
  String get isItHaram => 'Haram?';

  @override
  String get start => 'Rozpocznij';

  @override
  String get scanBarcode => 'Zeskanuj kod kreskowy';

  @override
  String get enterBarcode => 'Wprowadź kod kreskowy';

  @override
  String get orElse => 'Lub wprowadź kod kreskowy ręcznie';

  @override
  String get barcodeScanning => 'Skanowanie kodu kreskowego';

  @override
  String get scanning => 'Skanowanie...';

  @override
  String get noResult => 'Brak wyników';

  @override
  String get sorry => 'Przepraszamy';

  @override
  String get productNotFound => 'Nie udało się znaleźć produktu';

  @override
  String get ingredientsNotFound => 'Produkt nie zawiera danych o składnikach';

  @override
  String get reason => 'Możliwe przyczyny:';

  @override
  String get reason1 =>
      '1. Coś poszło nie tak podczas skanowania lub wpisywania kodu kreskowego.';

  @override
  String get reason2 => '2. Produkt nie jest dostępny w bazie danych.';

  @override
  String get reason3 =>
      '3. Może występować tymczasowy problem z serwerem bazy danych.';

  @override
  String get reason4 =>
      '4. Może występować problem z połączeniem internetowym.';

  @override
  String get tryAgain => 'Spróbuj ponownie';

  @override
  String get or => 'Lub';

  @override
  String get takeIngredientsPicture => 'Zrób zdjęcie składników';

  @override
  String get ingredientsImagePreview => 'Podgląd zdjęcia składników';

  @override
  String get ingredientsLang => 'Język składników:';

  @override
  String get enterProductName => 'Wprowadź nazwę produktu';

  @override
  String get productNameError => 'Nazwa produktu nie może być pusta!';

  @override
  String get cropImage => 'Przycinanie zdjęcia';

  @override
  String get uploadIngredientsImage => 'Prześlij zdjęcie składników';

  @override
  String get error => 'Błąd';

  @override
  String get errorOccurred =>
      'Wystąpił błąd podczas przesyłania zdjęcia, spróbuj ponownie później.';

  @override
  String get confirmIngredients => 'Potwierdź składniki';

  @override
  String get save => 'Zapisz';

  @override
  String get ingredientsTextError => 'Lista składników nie może być pusta!';

  @override
  String get searchAdditives => 'Szukaj dodatków po numerze E...';

  @override
  String get additiveNotFound => 'Nie znaleziono dodatku';

  @override
  String get halal => 'Halal';

  @override
  String get mushbooh => 'Mushbooh';

  @override
  String get haram => 'Haram';

  @override
  String get productAdditives => 'Dodatki w produkcie';

  @override
  String get productIngredients => 'Składniki produktu';

  @override
  String get productFetchError =>
      'Coś poszło nie tak, spróbuj ponownie później.';

  @override
  String get aboutApp => 'O aplikacji';

  @override
  String get explanation => 'Wyjaśnienie pojęć';

  @override
  String get howToUse => 'Jak korzystać';

  @override
  String get usagePolicy => 'Zasady użytkowania';

  @override
  String get donate => 'Wesprzyj nas';

  @override
  String get thanksForSupporting => 'Dziękujemy za wsparcie';

  @override
  String get donateWithPaypal => 'Wesprzyj przez PayPal';

  @override
  String get share => 'Udostępnij „Halal Food Pro” innym';
}
