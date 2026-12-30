import 'package:flutter/material.dart';
import 'package:halal_food/app_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:halal_food/l10n/app_localizations.dart';
import 'package:get_storage/get_storage.dart';
import 'package:flutter/services.dart';
import 'package:halal_food/providers/locale_notifier.dart';
import 'package:halal_food/theme/app_theme.dart';
import 'package:path_provider/path_provider.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'dart:io';

void main() async {
  await GetStorage.init();
  WidgetsFlutterBinding.ensureInitialized();
  await copyDatabaseToAppDataDirectory();

  //HttpOverrides.global = MyHttpOverrides();
  OpenFoodAPIConfiguration.userAgent = UserAgent(name: 'Halal Food Pro');
  runApp(ProviderScope(child: HalalFood()));
}

Future<void> copyDatabaseToAppDataDirectory() async {
  Directory appDocDir = await getApplicationDocumentsDirectory();
  String appDocPath = appDocDir.path;
  ByteData data = await rootBundle.load('assets/app_database.db');
  List<int> bytes = data.buffer.asUint8List();
  await File('$appDocPath/app_database.db').writeAsBytes(bytes);
}

class HalalFood extends ConsumerWidget {
  HalalFood({super.key});

  final _appRouter = AppRouter();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeNotifierProvider);

    return MaterialApp.router(
      title: 'Halal Food Pro',
      theme: AppTheme.light(),
      routerConfig: _appRouter.config(),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: const [
        Locale('en'),
        Locale('de'),
        Locale('fr'),
        Locale('es'),
        Locale('ar'),
      ],
      locale: locale,
      debugShowCheckedModeBanner: false,
    );
  }
}

/*class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context){
    return super.createHttpClient(context)
      ..badCertificateCallback = (X509Certificate cert, String host, int port) => true;
  }
}*/
