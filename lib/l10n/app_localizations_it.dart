// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get verse =>
      'O voi che credete, mangiate delle cose buone di cui vi abbiamo provvisto e rendete grazie ad Allah, se è davvero Lui che adorate';

  @override
  String get verseNum => '[Al-Baqarah: 172]';

  @override
  String get halalFood => 'Halal Food Pro';

  @override
  String get step1 => 'Scansiona il codice a barre del prodotto';

  @override
  String get step2 => 'Controlla lo stato del prodotto';

  @override
  String get step3 => 'Cerca gli additivi alimentari per verificarne lo stato';

  @override
  String get isItHalal => 'Halal?';

  @override
  String get isItMushbooh => 'Mushbooh?';

  @override
  String get isItHaram => 'Haram?';

  @override
  String get start => 'Inizia';

  @override
  String get scanBarcode => 'Scansiona il codice a barre';

  @override
  String get enterBarcode => 'Inserisci il codice a barre';

  @override
  String get orElse => 'Oppure inserisci manualmente il codice a barre';

  @override
  String get barcodeScanning => 'Scansione codice a barre';

  @override
  String get scanning => 'Scansione in corso...';

  @override
  String get noResult => 'Nessun risultato';

  @override
  String get sorry => 'Ci scusiamo';

  @override
  String get productNotFound => 'Impossibile trovare il prodotto';

  @override
  String get ingredientsNotFound =>
      'Il prodotto non dispone dei dati sugli ingredienti';

  @override
  String get reason => 'Il motivo potrebbe essere:';

  @override
  String get reason1 =>
      '1. Si è verificato un errore durante la scansione o l\'inserimento del codice a barre.';

  @override
  String get reason2 => '2. Il prodotto non è disponibile nel database.';

  @override
  String get reason3 =>
      '3. Potrebbe esserci un problema temporaneo con il server del database.';

  @override
  String get reason4 =>
      '4. Potrebbe esserci un problema con la tua connessione Internet.';

  @override
  String get tryAgain => 'Riprova';

  @override
  String get or => 'Oppure';

  @override
  String get takeIngredientsPicture => 'Scatta una foto degli ingredienti';

  @override
  String get ingredientsImagePreview => 'Anteprima foto ingredienti';

  @override
  String get ingredientsLang => 'Lingua degli ingredienti:';

  @override
  String get enterProductName => 'Inserisci il nome del prodotto';

  @override
  String get productNameError => 'Il nome del prodotto non può essere vuoto!';

  @override
  String get cropImage => 'Ritaglia immagine';

  @override
  String get uploadIngredientsImage => 'Carica foto degli ingredienti';

  @override
  String get error => 'Errore';

  @override
  String get errorOccurred =>
      'Si è verificato un errore durante il caricamento dell\'immagine, riprova più tardi.';

  @override
  String get confirmIngredients => 'Conferma ingredienti';

  @override
  String get save => 'Salva';

  @override
  String get ingredientsTextError =>
      'Gli ingredienti non possono essere vuoti!';

  @override
  String get searchAdditives => 'Cerca additivi per numero E...';

  @override
  String get additiveNotFound => 'Additivo non trovato';

  @override
  String get halal => 'Halal';

  @override
  String get mushbooh => 'Mushbooh';

  @override
  String get haram => 'Haram';

  @override
  String get productAdditives => 'Additivi del prodotto';

  @override
  String get productIngredients => 'Ingredienti del prodotto';

  @override
  String get productFetchError =>
      'Qualcosa è andato storto, riprova più tardi.';

  @override
  String get aboutApp => 'Informazioni sull\'app';

  @override
  String get explanation => 'Spiegazione dei termini';

  @override
  String get howToUse => 'Come si usa';

  @override
  String get usagePolicy => 'Politica di utilizzo';

  @override
  String get donate => 'Sostienici';

  @override
  String get thanksForSupporting => 'Grazie per il tuo supporto';

  @override
  String get donateWithPaypal => 'Dona con PayPal';

  @override
  String get share => 'Condividi “Halal Food Pro” con altri';
}
