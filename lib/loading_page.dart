import 'package:flutter/material.dart';
import 'package:halal_food/l10n/app_localizations.dart';
import 'package:halal_food/theme/app_theme.dart';

class LoadingPage extends StatelessWidget {
  const LoadingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final String langCode = Localizations.localeOf(context).languageCode;
    final bool isPortrait =
        MediaQuery.of(context).orientation == Orientation.portrait;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: AppCanvas(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.0, end: 1.0),
                duration: const Duration(milliseconds: 650),
                curve: Curves.easeOut,
                builder: (context, value, child) {
                  return Opacity(
                    opacity: value,
                    child: Transform.translate(
                      offset: Offset(0, 12 * (1 - value)),
                      child: child,
                    ),
                  );
                },
                child: Flex(
                  direction: isPortrait ? Axis.vertical : Axis.horizontal,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: isPortrait ? 176 : 140,
                          height: isPortrait ? 176 : 140,
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(36),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primaryDark.withValues(alpha: 0.14),
                                blurRadius: 24,
                                offset: const Offset(0, 12),
                              ),
                            ],
                          ),
                          child: Image.asset(
                            'assets/images/halal_food.png',
                            fit: BoxFit.contain,
                          ),
                        ),
                        const SizedBox(height: 22),
                        Text(
                          l10n.halalFood,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryDark,
                            height: 1.25,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'HALAL FOOD PRO',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: AppColors.gold,
                            letterSpacing: 1.6,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: isPortrait ? 44 : 0,
                      width: isPortrait ? 0 : 40,
                    ),
                    Flexible(
                      flex: isPortrait ? 0 : 1,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            l10n.verse,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: langCode == 'ar' ? 'QCF' : 'NotoSans',
                              fontSize: langCode == 'ar' ? 22 : 16,
                              color: AppColors.ink,
                              height: langCode == 'ar' ? 2.0 : 1.7,
                            ),
                          ),
                          const SizedBox(height: 18),
                          Text(
                            l10n.verseNum,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: AppColors.muted,
                            ),
                          ),
                          const SizedBox(height: 36),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _dot(AppColors.sage),
                              const SizedBox(width: 8),
                              _dot(AppColors.primary),
                              const SizedBox(width: 8),
                              _dot(AppColors.sage),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _dot(Color color) {
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}
