import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';
import 'package:halal_food/l10n/app_localizations.dart';
import 'package:halal_food/theme/app_theme.dart';
import 'package:halal_food/explanation_page/explanation_page_en.dart';
import 'package:halal_food/explanation_page/explanation_page_de.dart';
import 'package:halal_food/explanation_page/explanation_page_fr.dart';
import 'package:halal_food/explanation_page/explanation_page_es.dart';
import 'package:halal_food/explanation_page/explanation_page_ar.dart';

@RoutePage()
class ExplanationPage extends StatelessWidget {
  const ExplanationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppCanvas(
        child: SafeArea(
          child: Column(
            children: [
              AppHeader(
                title: AppLocalizations.of(context)!.explanation,
                leading: const AppBackButton(),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
                  child: AppCard(
                    padding: const EdgeInsets.all(20),
                    child: getExplanationPage(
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

  Widget getExplanationPage(String locale) {
    switch (locale) {
      case "en":
        return const ExplanationPageEn();
      case "de":
        return const ExplanationPageDe();
      case "fr":
        return const ExplanationPageFr();
      case "es":
        return const ExplanationPageEs();
      case "ar":
        return const ExplanationPageAr();
      default:
        return const ExplanationPageEn();
    }
  }
}
