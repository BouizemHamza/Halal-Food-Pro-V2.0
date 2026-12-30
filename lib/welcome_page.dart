import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';
import 'package:halal_food/app_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:halal_food/providers/welcome_notifier.dart';
import 'package:halal_food/providers/locale_notifier.dart';
import 'package:halal_food/l10n/app_localizations.dart';
import 'package:halal_food/theme/app_theme.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:get_storage/get_storage.dart';

@RoutePage()
class WelcomePage extends ConsumerWidget {
  WelcomePage({super.key});

  final CarouselSliderController controller = CarouselSliderController();
  final List<Map<String, dynamic>> languages = [
    {'name': 'English', 'flag': '🇺🇸', 'code': 'en'},
    {'name': 'Deutsch', 'flag': '🇩🇪', 'code': 'de'},
    {'name': 'Français', 'flag': '🇫🇷', 'code': 'fr'},
    {'name': 'Español', 'flag': '🇪🇸', 'code': 'es'},
    {'name': 'العربية', 'flag': '🇸🇦', 'code': 'ar'},
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = ref.watch(welcomeNotifierProvider);
    final bool isPortrait =
        MediaQuery.of(context).orientation == Orientation.portrait;
    final l10n = AppLocalizations.of(context)!;

    final bool isLast = current == 2;
    final String buttonLabel =
        isLast ? l10n.start : MaterialLocalizations.of(context).nextPageTooltip;

    return Scaffold(
      body: AppCanvas(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 10),
                child: Row(
                  children: [
                    if (current > 0)
                      AppBackButton(
                        onPressed: () => controller.animateToPage(current - 1),
                      )
                    else
                      const SizedBox(width: 44, height: 44),
                    Expanded(
                      child: Text(
                        l10n.halalFood,
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryDark,
                        ),
                      ),
                    ),
                    AppLanguageButton(
                      languages: languages,
                      onSelected: (String languageCode) {
                        GetStorage().write('locale', languageCode);
                        ref
                            .read(localeNotifierProvider.notifier)
                            .setLocale(Locale(languageCode));
                      },
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                child: Row(
                  children: List.generate(3, (i) {
                    return Expanded(
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        height: 5,
                        margin: EdgeInsetsDirectional.only(end: i < 2 ? 6 : 0),
                        decoration: BoxDecoration(
                          color: i <= current
                              ? AppColors.primary
                              : AppColors.border,
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                    );
                  }),
                ),
              ),
              Expanded(
                child: CarouselSlider(
                  carouselController: controller,
                  options: CarouselOptions(
                    scrollDirection: Axis.horizontal,
                    height: double.infinity,
                    viewportFraction: 1.0,
                    enlargeCenterPage: false,
                    enableInfiniteScroll: false,
                    onPageChanged: (index, reason) {
                      ref
                          .read(welcomeNotifierProvider.notifier)
                          .setCurrentPage(index);
                    },
                  ),
                  items: [
                    _OnboardingSlide(
                      isPortrait: isPortrait,
                      title: l10n.step1,
                      illustration: _StepCardFrame(
                        child: Image.asset(
                          'assets/images/scan_barcode.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    _OnboardingSlide(
                      isPortrait: isPortrait,
                      title: l10n.step2,
                      illustration: _StepCardFrame(
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Image.asset(
                              'assets/images/scanned_product.png',
                              fit: BoxFit.contain,
                            ),
                            Positioned(
                              top: 10,
                              left: 8,
                              child: AppStatusBadge(
                                status: 1,
                                label: l10n.isItHalal,
                                compact: true,
                              ),
                            ),
                            Positioned(
                              top: 48,
                              right: 8,
                              child: AppStatusBadge(
                                status: 2,
                                label: l10n.isItHaram,
                                compact: true,
                              ),
                            ),
                            Positioned(
                              bottom: 12,
                              left: 16,
                              child: AppStatusBadge(
                                status: 3,
                                label: l10n.isItMushbooh,
                                compact: true,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    _OnboardingSlide(
                      isPortrait: isPortrait,
                      title: l10n.step3,
                      illustration: _StepCardFrame(
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Image.asset(
                              'assets/images/search_additives.png',
                              fit: BoxFit.contain,
                            ),
                            const Positioned(
                              top: 16,
                              left: 10,
                              child: _AdditivePill(
                                label: 'E200',
                                bg: AppColors.halalSoft,
                                border: AppColors.halal,
                                text: AppColors.halalText,
                              ),
                            ),
                            const Positioned(
                              top: 16,
                              right: 10,
                              child: _AdditivePill(
                                label: 'E120',
                                bg: AppColors.haramSoft,
                                border: AppColors.haram,
                                text: AppColors.haramText,
                              ),
                            ),
                            const Positioned(
                              bottom: 16,
                              right: 26,
                              child: _AdditivePill(
                                label: 'E471',
                                bg: AppColors.mushboohSoft,
                                border: AppColors.mushbooh,
                                text: AppColors.mushboohText,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AppPrimaryButton(
                      label: isLast ? l10n.start : buttonLabel,
                      onPressed: () {
                        if (isLast) {
                          GetStorage().write('new_user', false);
                          context.router.replace(HomeRoute());
                        } else {
                          controller.animateToPage(current + 1);
                        }
                      },
                    ),
                    const SizedBox(height: 18),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [0, 1, 2].map((i) {
                        final active = current == i;
                        return GestureDetector(
                          onTap: () => controller.animateToPage(i),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 220),
                            width: active ? 26 : 10,
                            height: 10,
                            margin: const EdgeInsets.symmetric(horizontal: 5),
                            decoration: BoxDecoration(
                              color: active
                                  ? AppColors.primary
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(
                                color: active
                                    ? AppColors.primary
                                    : AppColors.sage,
                                width: 1.6,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OnboardingSlide extends StatelessWidget {
  const _OnboardingSlide({
    required this.isPortrait,
    required this.illustration,
    required this.title,
  });

  final bool isPortrait;
  final Widget illustration;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Flex(
        direction: isPortrait ? Axis.vertical : Axis.horizontal,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Flexible(
            flex: isPortrait ? 3 : 1,
            child: illustration,
          ),
          SizedBox(
            height: isPortrait ? 32 : 0,
            width: isPortrait ? 0 : 28,
          ),
          Flexible(
            flex: isPortrait ? 1 : 1,
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.ink,
                height: 1.45,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StepCardFrame extends StatelessWidget {
  const _StepCardFrame({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 280, maxHeight: 280),
      child: AppCard(
        radius: 28,
        padding: const EdgeInsets.all(16),
        child: Center(child: child),
      ),
    );
  }
}

class _AdditivePill extends StatelessWidget {
  const _AdditivePill({
    required this.label,
    required this.bg,
    required this.border,
    required this.text,
  });

  final String label;
  final Color bg;
  final Color border;
  final Color text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: border, width: 1.5),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: text,
          fontSize: 13,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
