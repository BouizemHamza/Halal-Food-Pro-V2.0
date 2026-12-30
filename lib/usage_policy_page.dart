import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';
import 'package:halal_food/l10n/app_localizations.dart';
import 'package:halal_food/l10n/localized_pages_data.dart';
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
        final data = kUsagePolicyContentByLang[locale];
        if (data != null) {
          return _LocalizedUsagePolicyContent(data: data);
        }
        return const UsagePolicyPageEn();
    }
  }
}

class _LocalizedUsagePolicyContent extends StatelessWidget {
  const _LocalizedUsagePolicyContent({required this.data});

  final Map<String, String> data;

  Widget _title(String text) => Text(
        text,
        style: const TextStyle(
          fontSize: 19,
          fontWeight: FontWeight.bold,
          color: AppColors.ink,
          height: 1.4,
        ),
      );

  Widget _para(String text) => Text(
        text,
        style: const TextStyle(fontSize: 16, color: AppColors.ink, height: 1.6),
      );

  Widget _bullet(String lead, String body) => RichText(
        text: TextSpan(
          style: const TextStyle(
            fontFamily: 'NotoSans',
            fontSize: 16,
            color: AppColors.ink,
            height: 1.6,
          ),
          children: [
            TextSpan(
              text: lead,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            TextSpan(text: body),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _title(data['s1Title']!),
        const SizedBox(height: 10),
        _para(data['s1Body']!),
        const SizedBox(height: 18),
        _title(data['s2Title']!),
        const SizedBox(height: 10),
        _para(data['s2Body']!),
        const SizedBox(height: 18),
        _title(data['s3Title']!),
        const SizedBox(height: 10),
        _bullet(data['s3_1Lead']!, data['s3_1Body']!),
        const SizedBox(height: 8),
        _bullet(data['s3_2Lead']!, data['s3_2Body']!),
        const SizedBox(height: 8),
        _bullet(data['s3_3Lead']!, data['s3_3Body']!),
        const SizedBox(height: 18),
        _title(data['s4Title']!),
        const SizedBox(height: 10),
        _bullet(data['s4_1Lead']!, data['s4_1Body']!),
        const SizedBox(height: 8),
        _bullet(data['s4_2Lead']!, data['s4_2Body']!),
        const SizedBox(height: 18),
        _title(data['s5Title']!),
        const SizedBox(height: 10),
        _bullet(data['s5_1Lead']!, data['s5_1Body']!),
        const SizedBox(height: 8),
        _bullet(data['s5_2Lead']!, data['s5_2Body']!),
        const SizedBox(height: 18),
        _title(data['s6Title']!),
        const SizedBox(height: 10),
        _para(data['s6Body']!),
        const SizedBox(height: 18),
        _title(data['s7Title']!),
        const SizedBox(height: 10),
        _para(data['s7Body1']!),
        const SizedBox(height: 10),
        _para(data['s7Body2']!),
      ],
    );
  }
}
