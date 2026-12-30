// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get verse => '믿는 자들이여, 내가 너희에게 베푼 좋은 양식을 먹고, 오직 알라만을 경배한다면 그분께 감사하라';

  @override
  String get verseNum => '[알바카라: 172]';

  @override
  String get halalFood => 'Halal Food Pro';

  @override
  String get step1 => '제품 바코드 스캔';

  @override
  String get step2 => '제품 상태 확인';

  @override
  String get step3 => '식품 첨가물 검색 및 상태 확인';

  @override
  String get isItHalal => '할랄인가요?';

  @override
  String get isItMushbooh => '무슈부인가요?';

  @override
  String get isItHaram => '하람인가요?';

  @override
  String get start => '시작하기';

  @override
  String get scanBarcode => '바코드 스캔';

  @override
  String get enterBarcode => '바코드 입력';

  @override
  String get orElse => '또는 바코드 직접 입력';

  @override
  String get barcodeScanning => '바코드 스캔';

  @override
  String get scanning => '스캔 중...';

  @override
  String get noResult => '결과 없음';

  @override
  String get sorry => '죄송합니다';

  @override
  String get productNotFound => '제품을 찾을 수 없습니다';

  @override
  String get ingredientsNotFound => '해당 제품의 성분 데이터가 없습니다';

  @override
  String get reason => '가능한 원인은 다음과 같습니다:';

  @override
  String get reason1 => '1. 바코드를 스캔하거나 입력하는 과정에서 오류가 발생했을 수 있습니다.';

  @override
  String get reason2 => '2. 데이터베이스에 등록되지 않은 제품일 수 있습니다.';

  @override
  String get reason3 => '3. 데이터베이스 서버에 일시적인 문제가 있을 수 있습니다.';

  @override
  String get reason4 => '4. 인터넷 연결에 문제가 있을 수 있습니다.';

  @override
  String get tryAgain => '다시 시도';

  @override
  String get or => '또는';

  @override
  String get takeIngredientsPicture => '성분표 사진 촬영';

  @override
  String get ingredientsImagePreview => '성분표 사진 미리보기';

  @override
  String get ingredientsLang => '성분표 언어:';

  @override
  String get enterProductName => '제품명 입력';

  @override
  String get productNameError => '제품명을 입력해 주세요!';

  @override
  String get cropImage => '이미지 자르기';

  @override
  String get uploadIngredientsImage => '성분표 사진 업로드';

  @override
  String get error => '오류';

  @override
  String get errorOccurred => '이미지를 업로드하는 중 오류가 발생했습니다. 나중에 다시 시도해 주세요.';

  @override
  String get confirmIngredients => '성분 확인';

  @override
  String get save => '저장';

  @override
  String get ingredientsTextError => '성분 내용을 입력해 주세요!';

  @override
  String get searchAdditives => 'E-번호로 첨가물 검색...';

  @override
  String get additiveNotFound => '첨가물을 찾을 수 없습니다';

  @override
  String get halal => '할랄';

  @override
  String get mushbooh => '무슈부';

  @override
  String get haram => '하람';

  @override
  String get productAdditives => '제품 첨가물';

  @override
  String get productIngredients => '제품 성분';

  @override
  String get productFetchError => '문제가 발생했습니다. 나중에 다시 시도해 주세요.';

  @override
  String get aboutApp => '앱 소개';

  @override
  String get explanation => '용어 설명';

  @override
  String get howToUse => '사용 방법';

  @override
  String get usagePolicy => '이용 약관';

  @override
  String get donate => '후원하기';

  @override
  String get thanksForSupporting => '후원해 주셔서 감사합니다';

  @override
  String get donateWithPaypal => 'PayPal로 후원하기';

  @override
  String get share => '다른 사람들과 “Halal Food Pro” 공유하기';
}
