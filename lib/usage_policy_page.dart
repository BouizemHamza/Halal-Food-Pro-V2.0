import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';
import 'package:halal_food/l10n/app_localizations.dart';
import 'package:halal_food/theme/app_theme.dart';
import 'package:halal_food/usage_policy_page/usage_policy_page_en.dart';
import 'package:halal_food/usage_policy_page/usage_policy_page_de.dart';
import 'package:halal_food/usage_policy_page/usage_policy_page_fr.dart';
import 'package:halal_food/usage_policy_page/usage_policy_page_es.dart';
import 'package:halal_food/usage_policy_page/usage_policy_page_ar.dart';

@RoutePage()
class UsagePolicyPage extends StatelessWidget {
  const UsagePolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppCanvas(
        child: SafeArea(
          child: Column(
            children: [
              AppHeader(
                title: AppLocalizations.of(context)!.usagePolicy,
                leading: const AppBackButton(),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
                  child: AppCard(
                    padding: const EdgeInsets.all(20),
                    child: getUsagePolicyPage(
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

  Widget getUsagePolicyPage(String locale) {
    switch (locale) {
      case "en":
        return const UsagePolicyPageEn();
      case "de":
        return const UsagePolicyPageDe();
      case "fr":
        return const UsagePolicyPageFr();
      case "es":
        return const UsagePolicyPageEs();
      case "ar":
        return const UsagePolicyPageAr();
      default:
        return const UsagePolicyPageEn();
    }
  }
}
