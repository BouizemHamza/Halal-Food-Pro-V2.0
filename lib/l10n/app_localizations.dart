import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_cs.dart';
import 'app_localizations_da.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('cs'),
    Locale('da'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('ms'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('ru'),
    Locale('sv'),
    Locale('zh')
  ];

  /// No description provided for @verse.
  ///
  /// In en, this message translates to:
  /// **'O you who have believed, eat from the good things which We have provided for you and be grateful to Allah if it is [indeed] Him that you worship'**
  String get verse;

  /// No description provided for @verseNum.
  ///
  /// In en, this message translates to:
  /// **'[Al-Baqarah: 172]'**
  String get verseNum;

  /// No description provided for @halalFood.
  ///
  /// In en, this message translates to:
  /// **'Halal Food Pro'**
  String get halalFood;

  /// No description provided for @step1.
  ///
  /// In en, this message translates to:
  /// **'Scan the product barcode'**
  String get step1;

  /// No description provided for @step2.
  ///
  /// In en, this message translates to:
  /// **'Check the product status'**
  String get step2;

  /// No description provided for @step3.
  ///
  /// In en, this message translates to:
  /// **'Search food additives to check their status'**
  String get step3;

  /// No description provided for @isItHalal.
  ///
  /// In en, this message translates to:
  /// **'Halal?'**
  String get isItHalal;

  /// No description provided for @isItMushbooh.
  ///
  /// In en, this message translates to:
  /// **'Mushbooh?'**
  String get isItMushbooh;

  /// No description provided for @isItHaram.
  ///
  /// In en, this message translates to:
  /// **'Haram?'**
  String get isItHaram;

  /// No description provided for @start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get start;

  /// No description provided for @scanBarcode.
  ///
  /// In en, this message translates to:
  /// **'Scan the barcode'**
  String get scanBarcode;

  /// No description provided for @enterBarcode.
  ///
  /// In en, this message translates to:
  /// **'Enter the barcode'**
  String get enterBarcode;

  /// No description provided for @orElse.
  ///
  /// In en, this message translates to:
  /// **'Or enter the barcode manually'**
  String get orElse;

  /// No description provided for @barcodeScanning.
  ///
  /// In en, this message translates to:
  /// **'Barcode scanning'**
  String get barcodeScanning;

  /// No description provided for @scanning.
  ///
  /// In en, this message translates to:
  /// **'Scanning...'**
  String get scanning;

  /// No description provided for @noResult.
  ///
  /// In en, this message translates to:
  /// **'No result'**
  String get noResult;

  /// No description provided for @sorry.
  ///
  /// In en, this message translates to:
  /// **'We apologize'**
  String get sorry;

  /// No description provided for @productNotFound.
  ///
  /// In en, this message translates to:
  /// **'We could not find a product'**
  String get productNotFound;

  /// No description provided for @ingredientsNotFound.
  ///
  /// In en, this message translates to:
  /// **'The product does not have ingredients data'**
  String get ingredientsNotFound;

  /// No description provided for @reason.
  ///
  /// In en, this message translates to:
  /// **'The reason could be:'**
  String get reason;

  /// No description provided for @reason1.
  ///
  /// In en, this message translates to:
  /// **'1. Something went wrong while scanning or writing the barcode.'**
  String get reason1;

  /// No description provided for @reason2.
  ///
  /// In en, this message translates to:
  /// **'2. The product is not available in the database.'**
  String get reason2;

  /// No description provided for @reason3.
  ///
  /// In en, this message translates to:
  /// **'3. There may be a temporary issue with the database server.'**
  String get reason3;

  /// No description provided for @reason4.
  ///
  /// In en, this message translates to:
  /// **'4. There may be an issue with your internet connection.'**
  String get reason4;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @or.
  ///
  /// In en, this message translates to:
  /// **'Or'**
  String get or;

  /// No description provided for @takeIngredientsPicture.
  ///
  /// In en, this message translates to:
  /// **'Take picture of ingredients'**
  String get takeIngredientsPicture;

  /// No description provided for @ingredientsImagePreview.
  ///
  /// In en, this message translates to:
  /// **'Ingredients image preview'**
  String get ingredientsImagePreview;

  /// No description provided for @ingredientsLang.
  ///
  /// In en, this message translates to:
  /// **'Ingredients language:'**
  String get ingredientsLang;

  /// No description provided for @enterProductName.
  ///
  /// In en, this message translates to:
  /// **'Enter product name'**
  String get enterProductName;

  /// No description provided for @productNameError.
  ///
  /// In en, this message translates to:
  /// **'Product name cannot be empty!'**
  String get productNameError;

  /// No description provided for @cropImage.
  ///
  /// In en, this message translates to:
  /// **'Image cropping'**
  String get cropImage;

  /// No description provided for @uploadIngredientsImage.
  ///
  /// In en, this message translates to:
  /// **'Upload ingredients image'**
  String get uploadIngredientsImage;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// No description provided for @errorOccurred.
  ///
  /// In en, this message translates to:
  /// **'An error occurred while uploading the image, please try again later.'**
  String get errorOccurred;

  /// No description provided for @confirmIngredients.
  ///
  /// In en, this message translates to:
  /// **'Confirm ingredients'**
  String get confirmIngredients;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @ingredientsTextError.
  ///
  /// In en, this message translates to:
  /// **'Ingredients cannot be empty!'**
  String get ingredientsTextError;

  /// No description provided for @searchAdditives.
  ///
  /// In en, this message translates to:
  /// **'Search additives by E Number...'**
  String get searchAdditives;

  /// No description provided for @additiveNotFound.
  ///
  /// In en, this message translates to:
  /// **'Additive could not be found'**
  String get additiveNotFound;

  /// No description provided for @halal.
  ///
  /// In en, this message translates to:
  /// **'Halal'**
  String get halal;

  /// No description provided for @mushbooh.
  ///
  /// In en, this message translates to:
  /// **'Mushbooh'**
  String get mushbooh;

  /// No description provided for @haram.
  ///
  /// In en, this message translates to:
  /// **'Haram'**
  String get haram;

  /// No description provided for @productAdditives.
  ///
  /// In en, this message translates to:
  /// **'Product Additives'**
  String get productAdditives;

  /// No description provided for @productIngredients.
  ///
  /// In en, this message translates to:
  /// **'Product Ingredients'**
  String get productIngredients;

  /// No description provided for @productFetchError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong, please try again later.'**
  String get productFetchError;

  /// No description provided for @aboutApp.
  ///
  /// In en, this message translates to:
  /// **'About the app'**
  String get aboutApp;

  /// No description provided for @explanation.
  ///
  /// In en, this message translates to:
  /// **'Explanatory titles'**
  String get explanation;

  /// No description provided for @howToUse.
  ///
  /// In en, this message translates to:
  /// **'How to use'**
  String get howToUse;

  /// No description provided for @usagePolicy.
  ///
  /// In en, this message translates to:
  /// **'Usage Policy'**
  String get usagePolicy;

  /// No description provided for @donate.
  ///
  /// In en, this message translates to:
  /// **'Support us'**
  String get donate;

  /// No description provided for @thanksForSupporting.
  ///
  /// In en, this message translates to:
  /// **'Thank you for supporting us'**
  String get thanksForSupporting;

  /// No description provided for @donateWithPaypal.
  ///
  /// In en, this message translates to:
  /// **'Donate with Paypal'**
  String get donateWithPaypal;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share “Halal Food Pro” with others'**
  String get share;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'ar',
        'cs',
        'da',
        'de',
        'en',
        'es',
        'fr',
        'id',
        'it',
        'ja',
        'ko',
        'ms',
        'nl',
        'pl',
        'pt',
        'ru',
        'sv',
        'zh'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'cs':
      return AppLocalizationsCs();
    case 'da':
      return AppLocalizationsDa();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'ms':
      return AppLocalizationsMs();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'sv':
      return AppLocalizationsSv();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
