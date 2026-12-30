// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get verse =>
      '信仰する者たちよ、われがあなたがたに授けた良いものを食べ、もし本当にアッラーのみを崇拝するのであれば、アッラーに感謝しなさい';

  @override
  String get verseNum => '[アル・バカラ章：172]';

  @override
  String get halalFood => 'Halal Food Pro';

  @override
  String get step1 => '商品のバーコードをスキャン';

  @override
  String get step2 => '商品のステータスを確認';

  @override
  String get step3 => '食品添加物を検索してステータスを確認';

  @override
  String get isItHalal => 'ハラール？';

  @override
  String get isItMushbooh => 'ムシュブーフ？';

  @override
  String get isItHaram => 'ハラーム？';

  @override
  String get start => '始める';

  @override
  String get scanBarcode => 'バーコードをスキャン';

  @override
  String get enterBarcode => 'バーコードを入力';

  @override
  String get orElse => 'またはバーコードを手動で入力';

  @override
  String get barcodeScanning => 'バーコードスキャン';

  @override
  String get scanning => 'スキャン中...';

  @override
  String get noResult => '結果なし';

  @override
  String get sorry => '申し訳ございません';

  @override
  String get productNotFound => '商品が見つかりませんでした';

  @override
  String get ingredientsNotFound => 'この商品の原材料データがありません';

  @override
  String get reason => '考えられる原因：';

  @override
  String get reason1 => '1. バーコードのスキャンまたは入力に誤りがあった可能性があります。';

  @override
  String get reason2 => '2. 商品がデータベースに登録されていません。';

  @override
  String get reason3 => '3. データベースサーバーに一時的な問題が発生している可能性があります。';

  @override
  String get reason4 => '4. インターネット接続に問題がある可能性があります。';

  @override
  String get tryAgain => 'もう一度試す';

  @override
  String get or => 'または';

  @override
  String get takeIngredientsPicture => '原材料の写真を撮る';

  @override
  String get ingredientsImagePreview => '原材料画像のプレビュー';

  @override
  String get ingredientsLang => '原材料の言語：';

  @override
  String get enterProductName => '商品名を入力';

  @override
  String get productNameError => '商品名を入力してください！';

  @override
  String get cropImage => '画像のトリミング';

  @override
  String get uploadIngredientsImage => '原材料画像をアップロード';

  @override
  String get error => 'エラー';

  @override
  String get errorOccurred => '画像のアップロード中にエラーが発生しました。しばらくしてからもう一度お試しください。';

  @override
  String get confirmIngredients => '原材料を確認';

  @override
  String get save => '保存';

  @override
  String get ingredientsTextError => '原材料を入力してください！';

  @override
  String get searchAdditives => 'E番号で添加物を検索...';

  @override
  String get additiveNotFound => '添加物が見つかりませんでした';

  @override
  String get halal => 'ハラール';

  @override
  String get mushbooh => 'ムシュブーフ';

  @override
  String get haram => 'ハラーム';

  @override
  String get productAdditives => '商品の添加物';

  @override
  String get productIngredients => '商品の原材料';

  @override
  String get productFetchError => '問題が発生しました。しばらくしてからもう一度お試しください。';

  @override
  String get aboutApp => 'アプリについて';

  @override
  String get explanation => '用語の解説';

  @override
  String get howToUse => '使い方';

  @override
  String get usagePolicy => '利用規約';

  @override
  String get donate => 'ご支援のお願い';

  @override
  String get thanksForSupporting => 'ご支援ありがとうございます';

  @override
  String get donateWithPaypal => 'PayPalで寄付する';

  @override
  String get share => '「Halal Food Pro」を他の人にシェアする';
}
