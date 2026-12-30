// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get verse => 'ﱭ ﱮ ﱯ ﱰ ﱱ ﱲ ﱳ ﱴ ﱵ ﱶ ﱷ ﱸ ﱹ ﱺ ﱻ';

  @override
  String get verseNum => '[البقرة: 172]';

  @override
  String get halalFood => 'حلال فود برو';

  @override
  String get step1 => 'امسح الرمز الشريطي للمنتج';

  @override
  String get step2 => 'تفقد حالة المنتج';

  @override
  String get step3 => 'ابحث عن المضافات الغذائية للتحقق من حالتها';

  @override
  String get isItHalal => 'حلال؟';

  @override
  String get isItMushbooh => 'مشبوه؟';

  @override
  String get isItHaram => 'حرام؟';

  @override
  String get start => 'ابدأ';

  @override
  String get scanBarcode => 'امسح الرمز الشريطي';

  @override
  String get enterBarcode => 'أدخل الرمز الشريطي';

  @override
  String get orElse => 'أو أدخل الرمز الشريطي يدوياً';

  @override
  String get barcodeScanning => 'مسح الرمز الشريطي';

  @override
  String get scanning => 'مسح...';

  @override
  String get noResult => 'لا توجد أي نتيجة';

  @override
  String get sorry => 'نعتذر';

  @override
  String get productNotFound => 'لم نتمكن من العثور على منتج';

  @override
  String get ingredientsNotFound => 'المنتج لا يحتوي على بيانات المكونات';

  @override
  String get reason => 'قد يكون السبب:';

  @override
  String get reason1 => '1. حدث خطأ ما أثناء مسح الرمز الشريطي أو كتابته.';

  @override
  String get reason2 => '2. المنتج غير متوفر في قاعدة البيانات.';

  @override
  String get reason3 => '3. قد تكون هنالك مشكلة مؤقتة في خادم قاعدة البيانات.';

  @override
  String get reason4 => '4. قد تكون هنالك مشكلة في اتصالك بالإنترنت.';

  @override
  String get tryAgain => 'حاول مرة أخرى';

  @override
  String get or => 'أو';

  @override
  String get takeIngredientsPicture => 'التقط صورة للمكونات';

  @override
  String get ingredientsImagePreview => 'معاينة صورة المكونات';

  @override
  String get ingredientsLang => 'لغة المكونات:';

  @override
  String get enterProductName => 'أدخل اسم المنتج...';

  @override
  String get productNameError => 'لا يمكن أن يكون اسم المنتج فارغاً!';

  @override
  String get cropImage => 'قص الصورة';

  @override
  String get uploadIngredientsImage => 'رفع صورة المكونات';

  @override
  String get error => 'خطأ';

  @override
  String get errorOccurred =>
      'حدث خطأ أثناء تحميل الصورة، يرجى المحاولة مرة أخرى لاحقاً.';

  @override
  String get confirmIngredients => 'تأكيد المكونات';

  @override
  String get save => 'حفظ';

  @override
  String get ingredientsTextError => 'لا يمكن أن تكون المكونات فارغة!';

  @override
  String get searchAdditives => 'ابحث عن المواد المضافة حسب الرقم إي...';

  @override
  String get additiveNotFound => 'تعذر العثور على المادة المضافة';

  @override
  String get halal => 'حلال';

  @override
  String get mushbooh => 'مشبوه';

  @override
  String get haram => 'حرام';

  @override
  String get productAdditives => 'المواد المضافة للمنتوج';

  @override
  String get productIngredients => 'مكونات المنتوج';

  @override
  String get productFetchError => 'لقد حدث خطأ ما، المرجو المحاولة لاحقا.';

  @override
  String get aboutApp => 'عن التطبيق';

  @override
  String get explanation => 'عناوين تفسيرية';

  @override
  String get howToUse => 'كيفية الاستخدام';

  @override
  String get usagePolicy => 'سياسة الاستخدام';

  @override
  String get donate => 'ادعمنا';

  @override
  String get thanksForSupporting => 'شكراً لك على دعمك لنا';

  @override
  String get donateWithPaypal => 'تبرع باستخدام بايبال';

  @override
  String get share => 'شارك ”حلال فود برو“ مع الآخرين';
}
