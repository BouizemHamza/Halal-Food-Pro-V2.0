// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

/// generated route for
/// [AboutPage]
class AboutRoute extends PageRouteInfo<void> {
  const AboutRoute({List<PageRouteInfo>? children})
      : super(AboutRoute.name, initialChildren: children);

  static const String name = 'AboutRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const AboutPage();
    },
  );
}

/// generated route for
/// [BarcodeScannerPage]
class BarcodeScannerRoute extends PageRouteInfo<void> {
  const BarcodeScannerRoute({List<PageRouteInfo>? children})
      : super(BarcodeScannerRoute.name, initialChildren: children);

  static const String name = 'BarcodeScannerRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const BarcodeScannerPage();
    },
  );
}

/// generated route for
/// [ConfirmIngredientsPage]
class ConfirmIngredientsRoute
    extends PageRouteInfo<ConfirmIngredientsRouteArgs> {
  ConfirmIngredientsRoute({
    Key? key,
    required String barcode,
    required String lang,
    required File image,
    required dynamic productName,
    List<PageRouteInfo>? children,
  }) : super(
          ConfirmIngredientsRoute.name,
          args: ConfirmIngredientsRouteArgs(
            key: key,
            barcode: barcode,
            lang: lang,
            image: image,
            productName: productName,
          ),
          initialChildren: children,
        );

  static const String name = 'ConfirmIngredientsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ConfirmIngredientsRouteArgs>();
      return ConfirmIngredientsPage(
        key: args.key,
        barcode: args.barcode,
        lang: args.lang,
        image: args.image,
        productName: args.productName,
      );
    },
  );
}

class ConfirmIngredientsRouteArgs {
  const ConfirmIngredientsRouteArgs({
    this.key,
    required this.barcode,
    required this.lang,
    required this.image,
    required this.productName,
  });

  final Key? key;

  final String barcode;

  final String lang;

  final File image;

  final dynamic productName;

  @override
  String toString() {
    return 'ConfirmIngredientsRouteArgs{key: $key, barcode: $barcode, lang: $lang, image: $image, productName: $productName}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ConfirmIngredientsRouteArgs) return false;
    return key == other.key &&
        barcode == other.barcode &&
        lang == other.lang &&
        image == other.image &&
        productName == other.productName;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      barcode.hashCode ^
      lang.hashCode ^
      image.hashCode ^
      productName.hashCode;
}

/// generated route for
/// [DonatePage]
class DonateRoute extends PageRouteInfo<void> {
  const DonateRoute({List<PageRouteInfo>? children})
      : super(DonateRoute.name, initialChildren: children);

  static const String name = 'DonateRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const DonatePage();
    },
  );
}

/// generated route for
/// [ExplanationPage]
class ExplanationRoute extends PageRouteInfo<void> {
  const ExplanationRoute({List<PageRouteInfo>? children})
      : super(ExplanationRoute.name, initialChildren: children);

  static const String name = 'ExplanationRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ExplanationPage();
    },
  );
}

/// generated route for
/// [HomePage]
class HomeRoute extends PageRouteInfo<HomeRouteArgs> {
  HomeRoute({Key? key, List<PageRouteInfo>? children})
      : super(
          HomeRoute.name,
          args: HomeRouteArgs(key: key),
          initialChildren: children,
        );

  static const String name = 'HomeRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<HomeRouteArgs>(
        orElse: () => const HomeRouteArgs(),
      );
      return HomePage(key: args.key);
    },
  );
}

class HomeRouteArgs {
  const HomeRouteArgs({this.key});

  final Key? key;

  @override
  String toString() {
    return 'HomeRouteArgs{key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! HomeRouteArgs) return false;
    return key == other.key;
  }

  @override
  int get hashCode => key.hashCode;
}

/// generated route for
/// [IngredientsImagePreviewPage]
class IngredientsImagePreviewRoute
    extends PageRouteInfo<IngredientsImagePreviewRouteArgs> {
  IngredientsImagePreviewRoute({
    Key? key,
    required String barcode,
    required File image,
    required bool noIngredients,
    List<PageRouteInfo>? children,
  }) : super(
          IngredientsImagePreviewRoute.name,
          args: IngredientsImagePreviewRouteArgs(
            key: key,
            barcode: barcode,
            image: image,
            noIngredients: noIngredients,
          ),
          initialChildren: children,
        );

  static const String name = 'IngredientsImagePreviewRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<IngredientsImagePreviewRouteArgs>();
      return IngredientsImagePreviewPage(
        key: args.key,
        barcode: args.barcode,
        image: args.image,
        noIngredients: args.noIngredients,
      );
    },
  );
}

class IngredientsImagePreviewRouteArgs {
  const IngredientsImagePreviewRouteArgs({
    this.key,
    required this.barcode,
    required this.image,
    required this.noIngredients,
  });

  final Key? key;

  final String barcode;

  final File image;

  final bool noIngredients;

  @override
  String toString() {
    return 'IngredientsImagePreviewRouteArgs{key: $key, barcode: $barcode, image: $image, noIngredients: $noIngredients}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! IngredientsImagePreviewRouteArgs) return false;
    return key == other.key &&
        barcode == other.barcode &&
        image == other.image &&
        noIngredients == other.noIngredients;
  }

  @override
  int get hashCode =>
      key.hashCode ^ barcode.hashCode ^ image.hashCode ^ noIngredients.hashCode;
}

/// generated route for
/// [LoadingScreen]
class LoadingRoute extends PageRouteInfo<void> {
  const LoadingRoute({List<PageRouteInfo>? children})
      : super(LoadingRoute.name, initialChildren: children);

  static const String name = 'LoadingRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const LoadingScreen();
    },
  );
}

/// generated route for
/// [ResultPage]
class ResultRoute extends PageRouteInfo<ResultRouteArgs> {
  ResultRoute({
    Key? key,
    required String barcode,
    List<PageRouteInfo>? children,
  }) : super(
          ResultRoute.name,
          args: ResultRouteArgs(key: key, barcode: barcode),
          initialChildren: children,
        );

  static const String name = 'ResultRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ResultRouteArgs>();
      return ResultPage(key: args.key, barcode: args.barcode);
    },
  );
}

class ResultRouteArgs {
  const ResultRouteArgs({this.key, required this.barcode});

  final Key? key;

  final String barcode;

  @override
  String toString() {
    return 'ResultRouteArgs{key: $key, barcode: $barcode}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ResultRouteArgs) return false;
    return key == other.key && barcode == other.barcode;
  }

  @override
  int get hashCode => key.hashCode ^ barcode.hashCode;
}

/// generated route for
/// [SearchPage]
class SearchRoute extends PageRouteInfo<SearchRouteArgs> {
  SearchRoute({Key? key, List<PageRouteInfo>? children})
      : super(
          SearchRoute.name,
          args: SearchRouteArgs(key: key),
          initialChildren: children,
        );

  static const String name = 'SearchRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SearchRouteArgs>(
        orElse: () => const SearchRouteArgs(),
      );
      return SearchPage(key: args.key);
    },
  );
}

class SearchRouteArgs {
  const SearchRouteArgs({this.key});

  final Key? key;

  @override
  String toString() {
    return 'SearchRouteArgs{key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SearchRouteArgs) return false;
    return key == other.key;
  }

  @override
  int get hashCode => key.hashCode;
}

/// generated route for
/// [UsagePolicyPage]
class UsagePolicyRoute extends PageRouteInfo<void> {
  const UsagePolicyRoute({List<PageRouteInfo>? children})
      : super(UsagePolicyRoute.name, initialChildren: children);

  static const String name = 'UsagePolicyRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const UsagePolicyPage();
    },
  );
}

/// generated route for
/// [WelcomePage]
class WelcomeRoute extends PageRouteInfo<WelcomeRouteArgs> {
  WelcomeRoute({Key? key, List<PageRouteInfo>? children})
      : super(
          WelcomeRoute.name,
          args: WelcomeRouteArgs(key: key),
          initialChildren: children,
        );

  static const String name = 'WelcomeRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<WelcomeRouteArgs>(
        orElse: () => const WelcomeRouteArgs(),
      );
      return WelcomePage(key: args.key);
    },
  );
}

class WelcomeRouteArgs {
  const WelcomeRouteArgs({this.key});

  final Key? key;

  @override
  String toString() {
    return 'WelcomeRouteArgs{key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! WelcomeRouteArgs) return false;
    return key == other.key;
  }

  @override
  int get hashCode => key.hashCode;
}
