import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:halal_food/loading_screen.dart';
import 'package:halal_food/welcome_page.dart';
import 'package:halal_food/home_page.dart';
import 'package:halal_food/barcode_scanner_page.dart';
import 'package:halal_food/result_page.dart';
import 'package:halal_food/ingredients_image_preview_page.dart';
import 'package:halal_food/confirm_ingredients_page.dart';
import 'package:halal_food/search_page.dart';
import 'package:halal_food/about_page.dart';
import 'package:halal_food/explanation_page.dart';
import 'package:halal_food/usage_policy_page.dart';
import 'package:halal_food/donate_page.dart';
import 'dart:io';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: LoadingRoute.page, initial: true),
    AutoRoute(page: WelcomeRoute.page, path: "/how-to-use"),
    AutoRoute(page: HomeRoute.page),
    AutoRoute(page: BarcodeScannerRoute.page),
    AutoRoute(page: ResultRoute.page),
    AutoRoute(page: IngredientsImagePreviewRoute.page),
    AutoRoute(page: ConfirmIngredientsRoute.page),
    AutoRoute(page: SearchRoute.page),
    AutoRoute(page: AboutRoute.page, path: '/about'),
    AutoRoute(page: ExplanationRoute.page, path: '/explanation'),
    AutoRoute(page: UsagePolicyRoute.page, path: '/usage-policy'),
    AutoRoute(page: DonateRoute.page, path: '/donate'),
  ];
}