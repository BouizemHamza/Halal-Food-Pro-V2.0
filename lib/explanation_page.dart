import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';
import 'package:halal_food/l10n/app_localizations.dart';
import 'package:halal_food/l10n/localized_pages_data.dart';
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
        final data = kExplanationContentByLang[locale];
        if (data != null) {
          return _LocalizedExplanationContent(data: data);
        }
        return const ExplanationPageEn();
    }
  }
}

class _LocalizedExplanationContent extends StatelessWidget {
  const _LocalizedExplanationContent({required this.data});

  final Map<String, String> data;

  Widget _leadPara(String lead, String body, Color leadColor) => RichText(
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
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: leadColor,
              ),
            ),
            TextSpan(text: body),
          ],
        ),
      );

  Widget _para(String text) => Text(
        text,
        style: const TextStyle(fontSize: 16, color: AppColors.ink, height: 1.6),
      );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _leadPara(data['halalLead']!, data['halalIntro']!, AppColors.halalText),
        const SizedBox(height: 10),
        _leadPara(data['halal1Lead']!, data['halal1Body']!, AppColors.ink),
        const SizedBox(height: 8),
        _leadPara(data['halal2Lead']!, data['halal2Body']!, AppColors.ink),
        const SizedBox(height: 8),
        _leadPara(data['halal3Lead']!, data['halal3Body']!, AppColors.ink),
        const SizedBox(height: 8),
        _leadPara(data['halal4Lead']!, data['halal4Body']!, AppColors.ink),
        const SizedBox(height: 8),
        _leadPara(data['halal5Lead']!, data['halal5Body']!, AppColors.ink),
        const SizedBox(height: 8),
        _para(data['halalOutro']!),
        const SizedBox(height: 20),
        _leadPara(data['haramLead']!, data['haramIntro']!, AppColors.haramText),
        const SizedBox(height: 10),
        _leadPara(data['haram1Lead']!, data['haram1Body']!, AppColors.ink),
        const SizedBox(height: 8),
        _leadPara(data['haram2Lead']!, data['haram2Body']!, AppColors.ink),
        const SizedBox(height: 8),
        _leadPara(data['haram3Lead']!, data['haram3Body']!, AppColors.ink),
        const SizedBox(height: 8),
        _leadPara(data['haram4Lead']!, data['haram4Body']!, AppColors.ink),
        const SizedBox(height: 8),
        _leadPara(data['haram5Lead']!, data['haram5Body']!, AppColors.ink),
        const SizedBox(height: 8),
        _leadPara(data['haram6Lead']!, data['haram6Body']!, AppColors.ink),
        const SizedBox(height: 8),
        _para(data['haramOutro']!),
        const SizedBox(height: 20),
        _leadPara(
          data['mushboohLead']!,
          data['mushboohIntro']!,
          AppColors.mushboohText,
        ),
        const SizedBox(height: 10),
        _para(data['mushboohOutro']!),
      ],
    );
  }
}
