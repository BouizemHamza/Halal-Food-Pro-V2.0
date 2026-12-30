import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';
import 'package:halal_food/l10n/app_localizations.dart';
import 'package:halal_food/l10n/localized_pages_data.dart';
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
        final data = kAboutContentByLang[locale];
        if (data != null) {
          return _LocalizedAboutContent(data: data);
        }
        return const AboutPageEn();
    }
  }
}

class _LocalizedAboutContent extends StatelessWidget {
  const _LocalizedAboutContent({required this.data});

  final Map<String, String> data;

  Widget _para(String text) => Text(
        text,
        style: const TextStyle(fontSize: 16, color: AppColors.ink, height: 1.6),
      );

  Widget _heading(String text) => Center(
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.bold,
            color: AppColors.ink,
          ),
        ),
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
        _para(data['intro1']!),
        const SizedBox(height: 10),
        _para(data['intro2']!),
        const SizedBox(height: 18),
        _heading(data['howTitle']!),
        const SizedBox(height: 12),
        _bullet(data['how1Lead']!, data['how1Body']!),
        const SizedBox(height: 8),
        _bullet(data['how2Lead']!, data['how2Body']!),
        const SizedBox(height: 8),
        _bullet(data['how3Lead']!, data['how3Body']!),
        const SizedBox(height: 18),
        _heading(data['featuresTitle']!),
        const SizedBox(height: 12),
        _bullet(data['feat1Lead']!, data['feat1Body']!),
        const SizedBox(height: 8),
        _bullet(data['feat2Lead']!, data['feat2Body']!),
        const SizedBox(height: 18),
        _heading(data['whyTitle']!),
        const SizedBox(height: 12),
        _para(data['why1']!),
        const SizedBox(height: 10),
        _para(data['why2']!),
      ],
    );
  }
}
