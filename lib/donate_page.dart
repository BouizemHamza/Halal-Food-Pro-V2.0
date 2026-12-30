import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';
import 'package:halal_food/l10n/app_localizations.dart';
import 'package:halal_food/theme/app_theme.dart';
import 'package:flutter_donation_buttons/flutter_donation_buttons.dart';
import 'package:appinio_social_share/appinio_social_share.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter/services.dart';
import 'dart:io';

@RoutePage()
class DonatePage extends StatefulWidget {
  const DonatePage({super.key});

  @override
  State<DonatePage> createState() => _DonatePageState();
}

class _DonatePageState extends State<DonatePage> {
  AppinioSocialShare appinioSocialShare = AppinioSocialShare();

  Future<void> _shareImageFromAssets(String socialMedia, String message) async {
    try {
      final ByteData byteData = await rootBundle.load('assets/images/share.jpg');
      final Directory tempDir = await getTemporaryDirectory();
      final File file = File('${tempDir.path}/share.jpg');
      await file.writeAsBytes(byteData.buffer.asUint8List());

      if (socialMedia == "Instagram") {
        shareToInstagram(message, file.path);
      } else if (socialMedia == "Twitter") {
        shareToTwitter(message, file.path);
      }
    } catch (e) {
      debugPrint('Error sharing image: $e');
    }
  }

  Future<void> shareToInstagram(String message, String filePath) async {
    if (Platform.isAndroid) {
      await appinioSocialShare.android.shareToInstagramFeed(message, filePath);
    } else if (Platform.isIOS) {
      await appinioSocialShare.iOS.shareToInstagramFeed(filePath);
    } else {
      throw Exception('Platform not supported');
    }
  }

  Future<void> shareToTwitter(String message, String filePath) async {
    if (Platform.isAndroid) {
      await appinioSocialShare.android.shareToTwitter(message, filePath);
    } else if (Platform.isIOS) {
      await appinioSocialShare.iOS.shareToTwitter(message, filePath);
    } else {
      throw Exception('Platform not supported');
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
              AppHeader(
                title: l10n.donate,
                leading: const AppBackButton(),
              ),
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Center(
                          child: Container(
                            width: 96,
                            height: 96,
                            decoration: const BoxDecoration(
                              color: AppColors.goldSoft,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.favorite_rounded,
                              color: AppColors.gold,
                              size: 48,
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        Text(
                          l10n.thanksForSupporting,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: AppColors.ink,
                            height: 1.35,
                          ),
                        ),
                        const SizedBox(height: 28),
                        SizedBox(
                          height: 56,
                          child: PayPalButton(
                            donationText: l10n.donateWithPaypal,
                            paypalButtonId: "53GL8RQNT6UQN",
                            style: ButtonStyle(
                              backgroundColor: const WidgetStatePropertyAll(
                                AppColors.primary,
                              ),
                              foregroundColor: const WidgetStatePropertyAll(
                                Colors.white,
                              ),
                              textStyle: const WidgetStatePropertyAll(
                                TextStyle(
                                  fontFamily: 'NotoSans',
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              padding: const WidgetStatePropertyAll(
                                EdgeInsets.symmetric(
                                  vertical: 14,
                                  horizontal: 20,
                                ),
                              ),
                              shape: WidgetStatePropertyAll(
                                RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              elevation: const WidgetStatePropertyAll(2),
                            ),
                          ),
                        ),
                        const SizedBox(height: 36),
                        Text(
                          l10n.share,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.ink,
                          ),
                        ),
                        const SizedBox(height: 14),
                        AppCard(
                          radius: 16,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 14,
                          ),
                          onTap: () {
                            _shareImageFromAssets(
                              "Instagram",
                              "#halal_food_pro",
                            );
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                'assets/images/instagram.png',
                                width: 28,
                                height: 28,
                              ),
                              const SizedBox(width: 12),
                              const Text(
                                'Instagram',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.ink,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        AppCard(
                          radius: 16,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 14,
                          ),
                          onTap: () {
                            _shareImageFromAssets(
                              "Twitter",
                              "https://play.google.com/store/apps/details?id=com.halalpro.halal_food https://apps.apple.com/app/halal-food-pro/id6504997858",
                            );
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                'assets/images/x.png',
                                width: 28,
                                height: 28,
                              ),
                              const SizedBox(width: 12),
                              const Text(
                                'X',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.ink,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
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
}
