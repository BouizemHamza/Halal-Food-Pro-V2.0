// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get verse =>
      'О те, которые уверовали! Вкушайте дозволенные блага, которыми Мы наделили вас, и будьте благодарны Аллаху, если только вы поклоняетесь Ему';

  @override
  String get verseNum => '[Аль-Бакара: 172]';

  @override
  String get halalFood => 'Halal Food Pro';

  @override
  String get step1 => 'Отсканируйте штрихкод продукта';

  @override
  String get step2 => 'Проверьте статус продукта';

  @override
  String get step3 => 'Ищите пищевые добавки для проверки их статуса';

  @override
  String get isItHalal => 'Халяль?';

  @override
  String get isItMushbooh => 'Машбух?';

  @override
  String get isItHaram => 'Харам?';

  @override
  String get start => 'Начать';

  @override
  String get scanBarcode => 'Сканировать штрихкод';

  @override
  String get enterBarcode => 'Ввести штрихкод';

  @override
  String get orElse => 'Или введите штрихкод вручную';

  @override
  String get barcodeScanning => 'Сканирование штрихкода';

  @override
  String get scanning => 'Сканирование...';

  @override
  String get noResult => 'Нет результатов';

  @override
  String get sorry => 'Приносим извинения';

  @override
  String get productNotFound => 'Нам не удалось найти продукт';

  @override
  String get ingredientsNotFound => 'У этого продукта нет данных о составе';

  @override
  String get reason => 'Возможные причины:';

  @override
  String get reason1 =>
      '1. Произошла ошибка при сканировании или вводе штрихкода.';

  @override
  String get reason2 => '2. Продукт отсутствует в базе данных.';

  @override
  String get reason3 =>
      '3. Возможна временная проблема с сервером базы данных.';

  @override
  String get reason4 => '4. Возможна проблема с вашим интернет-соединением.';

  @override
  String get tryAgain => 'Попробовать снова';

  @override
  String get or => 'Или';

  @override
  String get takeIngredientsPicture => 'Сфотографировать состав';

  @override
  String get ingredientsImagePreview => 'Предпросмотр фото состава';

  @override
  String get ingredientsLang => 'Язык состава:';

  @override
  String get enterProductName => 'Введите название продукта';

  @override
  String get productNameError => 'Название продукта не может быть пустым!';

  @override
  String get cropImage => 'Обрезка изображения';

  @override
  String get uploadIngredientsImage => 'Загрузить фото состава';

  @override
  String get error => 'Ошибка';

  @override
  String get errorOccurred =>
      'Произошла ошибка при загрузке изображения, пожалуйста, попробуйте позже.';

  @override
  String get confirmIngredients => 'Подтвердить состав';

  @override
  String get save => 'Сохранить';

  @override
  String get ingredientsTextError => 'Состав не может быть пустым!';

  @override
  String get searchAdditives => 'Поиск добавок по E-коду...';

  @override
  String get additiveNotFound => 'Добавка не найдена';

  @override
  String get halal => 'Халяль';

  @override
  String get mushbooh => 'Машбух';

  @override
  String get haram => 'Харам';

  @override
  String get productAdditives => 'Добавки в продукте';

  @override
  String get productIngredients => 'Состав продукта';

  @override
  String get productFetchError =>
      'Что-то пошло не так, пожалуйста, попробуйте позже.';

  @override
  String get aboutApp => 'О приложении';

  @override
  String get explanation => 'Пояснения';

  @override
  String get howToUse => 'Как пользоваться';

  @override
  String get usagePolicy => 'Политика использования';

  @override
  String get donate => 'Поддержать нас';

  @override
  String get thanksForSupporting => 'Спасибо за вашу поддержку';

  @override
  String get donateWithPaypal => 'Поддержать через PayPal';

  @override
  String get share => 'Поделиться «Halal Food Pro» с другими';
}
