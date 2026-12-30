// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get verse =>
      'O jullie die geloven, eet van de goede dingen waarmee Wij jullie hebben voorzien en wees Allah dankbaar, als Hij het [werkelijk] is Die jullie aanbidden';

  @override
  String get verseNum => '[Al-Baqarah: 172]';

  @override
  String get halalFood => 'Halal Food Pro';

  @override
  String get step1 => 'Scan de barcode van het product';

  @override
  String get step2 => 'Controleer de status van het product';

  @override
  String get step3 => 'Zoek voedseladditieven op om hun status te controleren';

  @override
  String get isItHalal => 'Halal?';

  @override
  String get isItMushbooh => 'Mushbooh?';

  @override
  String get isItHaram => 'Haram?';

  @override
  String get start => 'Start';

  @override
  String get scanBarcode => 'Scan de barcode';

  @override
  String get enterBarcode => 'Voer de barcode in';

  @override
  String get orElse => 'Of voer de barcode handmatig in';

  @override
  String get barcodeScanning => 'Barcode scannen';

  @override
  String get scanning => 'Scannen...';

  @override
  String get noResult => 'Geen resultaat';

  @override
  String get sorry => 'Onze excuses';

  @override
  String get productNotFound => 'We konden geen product vinden';

  @override
  String get ingredientsNotFound =>
      'Het product bevat geen ingrediëntengegevens';

  @override
  String get reason => 'De reden kan zijn:';

  @override
  String get reason1 =>
      '1. Er is iets misgegaan tijdens het scannen of invoeren van de barcode.';

  @override
  String get reason2 => '2. Het product is niet beschikbaar in de database.';

  @override
  String get reason3 =>
      '3. Er is mogelijk een tijdelijk probleem met de databaseserver.';

  @override
  String get reason4 =>
      '4. Er is mogelijk een probleem met je internetverbinding.';

  @override
  String get tryAgain => 'Opnieuw proberen';

  @override
  String get or => 'Of';

  @override
  String get takeIngredientsPicture => 'Maak een foto van de ingrediënten';

  @override
  String get ingredientsImagePreview => 'Voorbeeld van ingrediëntenfoto';

  @override
  String get ingredientsLang => 'Taal van de ingrediënten:';

  @override
  String get enterProductName => 'Voer productnaam in';

  @override
  String get productNameError => 'Productnaam mag niet leeg zijn!';

  @override
  String get cropImage => 'Afbeelding bijsnijden';

  @override
  String get uploadIngredientsImage => 'Ingrediëntenfoto uploaden';

  @override
  String get error => 'Fout';

  @override
  String get errorOccurred =>
      'Er is een fout opgetreden bij het uploaden van de afbeelding, probeer het later opnieuw.';

  @override
  String get confirmIngredients => 'Ingrediënten bevestigen';

  @override
  String get save => 'Opslaan';

  @override
  String get ingredientsTextError => 'Ingrediënten mogen niet leeg zijn!';

  @override
  String get searchAdditives => 'Zoek additieven op E-nummer...';

  @override
  String get additiveNotFound => 'Additief kon niet worden gevonden';

  @override
  String get halal => 'Halal';

  @override
  String get mushbooh => 'Mushbooh';

  @override
  String get haram => 'Haram';

  @override
  String get productAdditives => 'Productadditieven';

  @override
  String get productIngredients => 'Productingrediënten';

  @override
  String get productFetchError =>
      'Er is iets misgegaan, probeer het later opnieuw.';

  @override
  String get aboutApp => 'Over de app';

  @override
  String get explanation => 'Uitleg van termen';

  @override
  String get howToUse => 'Hoe te gebruiken';

  @override
  String get usagePolicy => 'Gebruiksbeleid';

  @override
  String get donate => 'Steun ons';

  @override
  String get thanksForSupporting => 'Bedankt voor je steun';

  @override
  String get donateWithPaypal => 'Doneer met PayPal';

  @override
  String get share => 'Deel “Halal Food Pro” met anderen';
}
