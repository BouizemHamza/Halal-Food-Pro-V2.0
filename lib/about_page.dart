import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';
import 'package:halal_food/l10n/app_localizations.dart';
import 'package:halal_food/theme/app_theme.dart';
import 'package:halal_food/about_page/about_page_en.dart';
import 'package:halal_food/about_page/about_page_de.dart';
import 'package:halal_food/about_page/about_page_fr.dart';
import 'package:halal_food/about_page/about_page_es.dart';
import 'package:halal_food/about_page/about_page_ar.dart';

@RoutePage()
class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppCanvas(
        child: SafeArea(
          child: Column(
            children: [
              AppHeader(
                title: AppLocalizations.of(context)!.aboutApp,
                leading: const AppBackButton(),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
                  child: AppCard(
                    padding: const EdgeInsets.all(20),
                    child: getAboutPage(
                      Localizations.localeOf(context).languageCode,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget getAboutPage(String locale) {
    switch (locale) {
      case "en":
        return const AboutPageEn();
      case "de":
        return const AboutPageDe();
      case "fr":
        return const AboutPageFr();
      case "es":
        return const AboutPageEs();
      case "ar":
        return const AboutPageAr();
      default:
        return const AboutPageEn();
    }
  }
}
