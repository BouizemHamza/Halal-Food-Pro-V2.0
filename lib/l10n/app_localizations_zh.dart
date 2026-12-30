// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get verse => '信道的人们啊！你们可以吃我所供给你们的佳美的食物，你们当感谢真主，如果你们只崇拜他。';

  @override
  String get verseNum => '[黄牛章：172]';

  @override
  String get halalFood => 'Halal Food Pro';

  @override
  String get step1 => '扫描产品条形码';

  @override
  String get step2 => '查看产品清真状态';

  @override
  String get step3 => '搜索食品添加剂以查看其状态';

  @override
  String get isItHalal => '清真？';

  @override
  String get isItMushbooh => '存疑？';

  @override
  String get isItHaram => '非清真？';

  @override
  String get start => '开始';

  @override
  String get scanBarcode => '扫描条形码';

  @override
  String get enterBarcode => '输入条形码';

  @override
  String get orElse => '或手动输入条形码';

  @override
  String get barcodeScanning => '条形码扫描';

  @override
  String get scanning => '正在扫描...';

  @override
  String get noResult => '无结果';

  @override
  String get sorry => '非常抱歉';

  @override
  String get productNotFound => '未能找到该产品';

  @override
  String get ingredientsNotFound => '该产品暂无配料数据';

  @override
  String get reason => '可能的原因如下：';

  @override
  String get reason1 => '1. 扫描或输入条形码时出现错误。';

  @override
  String get reason2 => '2. 数据库中尚未收录该产品。';

  @override
  String get reason3 => '3. 数据库服务器可能存在临时故障。';

  @override
  String get reason4 => '4. 您的网络连接可能存在问题。';

  @override
  String get tryAgain => '重试';

  @override
  String get or => '或';

  @override
  String get takeIngredientsPicture => '拍摄配料表照片';

  @override
  String get ingredientsImagePreview => '配料图片预览';

  @override
  String get ingredientsLang => '配料语言：';

  @override
  String get enterProductName => '输入产品名称';

  @override
  String get productNameError => '产品名称不能为空！';

  @override
  String get cropImage => '裁剪图片';

  @override
  String get uploadIngredientsImage => '上传配料图片';

  @override
  String get error => '错误';

  @override
  String get errorOccurred => '上传图片时发生错误，请稍后重试。';

  @override
  String get confirmIngredients => '确认配料';

  @override
  String get save => '保存';

  @override
  String get ingredientsTextError => '配料不能为空！';

  @override
  String get searchAdditives => '按 E 编码搜索添加剂...';

  @override
  String get additiveNotFound => '未找到该添加剂';

  @override
  String get halal => '清真';

  @override
  String get mushbooh => '存疑';

  @override
  String get haram => '非清真';

  @override
  String get productAdditives => '产品添加剂';

  @override
  String get productIngredients => '产品配料';

  @override
  String get productFetchError => '出现错误，请稍后重试。';

  @override
  String get aboutApp => '关于应用';

  @override
  String get explanation => '术语说明';

  @override
  String get howToUse => '使用指南';

  @override
  String get usagePolicy => '使用政策';

  @override
  String get donate => '支持我们';

  @override
  String get thanksForSupporting => '感谢您的支持';

  @override
  String get donateWithPaypal => '通过 PayPal 捐赠';

  @override
  String get share => '与他人分享“Halal Food Pro”';
}
