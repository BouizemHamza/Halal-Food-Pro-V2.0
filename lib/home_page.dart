import 'dart:io';

import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:halal_food/app_router.dart';
import 'package:halal_food/l10n/app_localizations.dart';
import 'package:halal_food/providers/locale_notifier.dart';
import 'package:halal_food/theme/app_theme.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:get_storage/get_storage.dart';

final isHoveredProvider = StateProvider<bool>((ref) => false);

@RoutePage()
class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  final TextEditingController _barcodeController = TextEditingController();

  final List<Map<String, dynamic>> languages = const [
    {'name': 'English', 'flag': '🇺🇸', 'code': 'en'},
    {'name': 'Deutsch', 'flag': '🇩🇪', 'code': 'de'},
    {'name': 'Français', 'flag': '🇫🇷', 'code': 'fr'},
    {'name': 'Español', 'flag': '🇪🇸', 'code': 'es'},
    {'name': 'العربية', 'flag': '🇸🇦', 'code': 'ar'},
  ];

  @override
  void dispose() {
    _barcodeController.dispose();
    super.dispose();
  }

  void _submitBarcode(String value) {
    final barcode = value.trim();
    if (barcode.isNotEmpty && barcode.length >= 8) {
      context.router.push(ResultRoute(barcode: barcode));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: AppCanvas(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 10),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.halalFood,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 26,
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
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Primary hero barcode scan card
                      Material(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(24),
                        elevation: 3,
                        shadowColor: AppColors.primaryDark.withValues(alpha: 0.3),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(24),
                          onTap: () =>
                              context.router.push(const BarcodeScannerRoute()),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 30,
                            ),
                            child: Column(
                              children: [
                                Container(
                                  width: 78,
                                  height: 78,
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: const Icon(
                                    Symbols.barcode_scanner,
                                    color: Colors.white,
                                    size: 48,
                                    weight: 500,
                                  ),
                                ),
                                const SizedBox(height: 18),
                                Text(
                                  l10n.scanBarcode,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    height: 1.3,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  '${l10n.halal} • ${l10n.haram} • ${l10n.mushbooh}',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.white.withValues(alpha: 0.88),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 26),
                      Text(
                        l10n.orElse,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.ink,
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _barcodeController,
                        keyboardType: const TextInputType.numberWithOptions(
                          signed: true,
                        ),
                        textInputAction: TextInputAction.search,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.ink,
                        ),
                        decoration: InputDecoration(
                          hintText: l10n.enterBarcode,
                          prefixIcon: const Icon(
                            Symbols.barcode,
                            color: AppColors.muted,
                            size: 26,
                          ),
                          suffixIcon: IconButton(
                            onPressed: () =>
                                _submitBarcode(_barcodeController.text),
                            icon: const Icon(
                              Symbols.arrow_forward,
                              color: AppColors.primary,
                              weight: 700,
                            ),
                          ),
                        ),
                        onSubmitted: _submitBarcode,
                      ),
                      const SizedBox(height: 26),
                      _HomeNavTile(
                        title: l10n.searchAdditives,
                        icon: Symbols.search,
                        onTap: () => context.router.push(SearchRoute()),
                      ),
                      const SizedBox(height: 10),
                      _HomeNavTile(
                        title: l10n.aboutApp,
                        icon: Symbols.info,
                        onTap: () => context.router.pushPath('/about'),
                      ),
                      const SizedBox(height: 10),
                      _HomeNavTile(
                        title: l10n.explanation,
                        icon: Symbols.menu_book,
                        onTap: () => context.router.pushPath('/explanation'),
                      ),
                      const SizedBox(height: 10),
                      _HomeNavTile(
                        title: l10n.howToUse,
                        icon: Symbols.help,
                        onTap: () => context.router.pushPath('/how-to-use'),
                      ),
                      const SizedBox(height: 10),
                      _HomeNavTile(
                        title: l10n.usagePolicy,
                        icon: Symbols.policy,
                        onTap: () => context.router.pushPath('/usage-policy'),
                      ),
                      if (Platform.isAndroid) ...[
                        const SizedBox(height: 10),
                        _HomeNavTile(
                          title: l10n.donate,
                          icon: Symbols.favorite,
                          backgroundColor: AppColors.goldSoft,
                          borderColor: AppColors.gold.withValues(alpha: 0.55),
                          iconColor: AppColors.gold,
                          onTap: () => context.router.pushPath('/donate'),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HomeNavTile extends StatelessWidget {
  const _HomeNavTile({
    required this.title,
    required this.icon,
    required this.onTap,
    this.backgroundColor = AppColors.surface,
    this.borderColor = AppColors.border,
    this.iconColor = AppColors.primary,
  });

  final String title;
  final IconData icon;
  final VoidCallback onTap;
  final Color backgroundColor;
  final Color borderColor;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      color: backgroundColor,
      borderColor: borderColor,
      radius: 16,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      onTap: onTap,
      child: Row(
        children: [
          Icon(icon, color: iconColor, size: 22, weight: 600),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: AppColors.ink,
              ),
            ),
          ),
          const SizedBox(width: 8),
          const Icon(
            Icons.chevron_right_rounded,
            color: AppColors.muted,
            size: 22,
          ),
        ],
      ),
    );
  }
}
