import 'dart:io';

import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';
import 'package:halal_food/app_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:halal_food/providers/result_provider.dart';
import 'package:halal_food/l10n/app_localizations.dart';
import 'package:halal_food/theme/app_theme.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:intl/intl.dart' as intl;

@RoutePage()
class ResultPage extends ConsumerWidget {
  final String barcode;

  const ResultPage({super.key, required this.barcode});

  Future<void> _captureIngredientsImage(
    BuildContext context,
    bool noIngredients,
  ) async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? photo = await picker.pickImage(source: ImageSource.camera);

      if (photo != null && context.mounted) {
        final croppedFile = await ImageCropper().cropImage(
          sourcePath: photo.path,
          uiSettings: [
            AndroidUiSettings(
              toolbarTitle: AppLocalizations.of(context)!.cropImage,
              toolbarColor: AppColors.primary,
              toolbarWidgetColor: Colors.white,
              showCropGrid: false,
              initAspectRatio: CropAspectRatioPreset.original,
              lockAspectRatio: false,
              aspectRatioPresets: [CropAspectRatioPreset.original],
            ),
            IOSUiSettings(
              title: AppLocalizations.of(context)!.cropImage,
              aspectRatioLockEnabled: false,
              aspectRatioPresets: [CropAspectRatioPreset.original],
            ),
          ],
        );

        if (croppedFile != null && context.mounted) {
          context.router.push(
            IngredientsImagePreviewRoute(
              barcode: barcode,
              image: File(croppedFile.path),
              noIngredients: noIngredients,
            ),
          );
        }
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String langCode = Localizations.localeOf(context).languageCode;
    final AsyncValue<Map<String, dynamic>> product =
        ref.watch(productProvider(barcode, langCode));
    final l10n = AppLocalizations.of(context)!;

    return product.when(
      data: (data) {
        final int status = data['status'] as int;
        final Color sColor = AppColors.statusColor(status);
        final Color sSoft = AppColors.statusSoft(status);
        final Color sText = AppColors.statusText(status);
        final String statusText = AppColors.statusLabel(context, status);
        final String ingredientsText = (data['ingredients'] ?? '').toString();
        final List additivesList = (data['additives_list'] as List?) ?? [];
        final List ingredientsList = (data['ingredients_list'] as List?) ?? [];

        return Scaffold(
          body: AppCanvas(
            child: SafeArea(
              child: Column(
                children: [
                  AppHeader(
                    title: (data['title'] ?? '').toString(),
                    leading: const AppBackButton(),
                  ),
                  Expanded(
                    child: Scrollbar(
                      thickness: 6,
                      radius: const Radius.circular(999),
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // Large status hero banner
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 22,
                              ),
                              decoration: BoxDecoration(
                                color: sSoft,
                                borderRadius: BorderRadius.circular(24),
                                border: Border.all(
                                  color: sColor,
                                  width: 1.8,
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    width: 56,
                                    height: 56,
                                    decoration: BoxDecoration(
                                      color: sColor,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      AppColors.statusIcon(status),
                                      color: Colors.white,
                                      size: 32,
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Flexible(
                                    child: Text(
                                      statusText,
                                      style: TextStyle(
                                        color: sText,
                                        fontSize: 30,
                                        fontWeight: FontWeight.bold,
                                        height: 1.2,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 16),

                            // Product summary card
                            AppCard(
                              padding: const EdgeInsets.all(14),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(14),
                                    child: Container(
                                      width: 88,
                                      height: 88,
                                      color: AppColors.bg,
                                      child: data['image'] != null
                                          ? Image.network(
                                              data['image'],
                                              fit: BoxFit.contain,
                                              errorBuilder: (_, __, ___) =>
                                                  Image.asset(
                                                'assets/images/product_placeholder.webp',
                                                fit: BoxFit.contain,
                                              ),
                                            )
                                          : Image.asset(
                                              'assets/images/product_placeholder.webp',
                                              fit: BoxFit.contain,
                                            ),
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          (data['title'] ?? '').toString(),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                            color: AppColors.ink,
                                            height: 1.3,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          barcode,
                                          style: const TextStyle(
                                            fontSize: 13,
                                            color: AppColors.muted,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        if (data['halal_label'] == true ||
                                            data['vegan_label'] == true) ...[
                                          const SizedBox(height: 10),
                                          Wrap(
                                            spacing: 8,
                                            runSpacing: 6,
                                            children: [
                                              if (data['halal_label'] == true)
                                                _LabelBadge(
                                                  asset:
                                                      'assets/images/halal.svg',
                                                  label: l10n.halal,
                                                ),
                                              if (data['vegan_label'] == true)
                                                _LabelBadge(
                                                  asset:
                                                      'assets/images/vegan.svg',
                                                  label: 'Vegan',
                                                ),
                                            ],
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 22),

                            // Raw ingredients card
                            if (ingredientsText.isNotEmpty) ...[
                              Text(
                                l10n.productIngredients,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.ink,
                                ),
                              ),
                              const SizedBox(height: 10),
                              AppCard(
                                padding: const EdgeInsets.all(16),
                                child: Text(
                                  ingredientsText,
                                  textDirection:
                                      intl.Bidi.hasAnyRtl(ingredientsText)
                                          ? TextDirection.rtl
                                          : TextDirection.ltr,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: AppColors.ink,
                                    height: 1.6,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 22),
                            ],

                            // Additives list
                            if (additivesList.isNotEmpty) ...[
                              Text(
                                l10n.productAdditives,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.ink,
                                ),
                              ),
                              const SizedBox(height: 10),
                              ...additivesList.map((raw) {
                                final Map<String, dynamic> additive =
                                    Map<String, dynamic>.from(raw as Map);
                                return _ExpandableStatusCard(
                                  title: (additive['e_number'] ?? '').toString(),
                                  description: (additive['description']
                                              ?[langCode] ??
                                          additive['description']?['en'] ??
                                          '')
                                      .toString(),
                                  status: additive['status'] as int,
                                  initiallyExpanded: additivesList.length <= 2,
                                );
                              }),
                              const SizedBox(height: 14),
                            ],

                            // Analyzed ingredients list
                            if (ingredientsList.isNotEmpty) ...[
                              Text(
                                l10n.productIngredients,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.ink,
                                ),
                              ),
                              const SizedBox(height: 10),
                              ...ingredientsList.map((raw) {
                                final Map<String, dynamic> ingredient =
                                    Map<String, dynamic>.from(raw as Map);
                                return _ExpandableStatusCard(
                                  title: (ingredient['name']?[langCode] ??
                                          ingredient['name']?['en'] ??
                                          '')
                                      .toString(),
                                  description: (ingredient['description']
                                              ?[langCode] ??
                                          ingredient['description']?['en'] ??
                                          '')
                                      .toString(),
                                  status: ingredient['status'] as int,
                                  showAccentStrip: true,
                                );
                              }),
                            ],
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
      },
      error: (err, _) {
        if (product.isRefreshing) {
          return const LoadingWidget();
        }
        return Scaffold(
          body: AppCanvas(
            child: SafeArea(
              child: Column(
                children: [
                  AppHeader(
                    title: l10n.noResult,
                    leading: const AppBackButton(),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          AppCard(
                            color: AppColors.unknownSoft,
                            borderColor: AppColors.border,
                            radius: 24,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 28,
                            ),
                            child: Column(
                              children: [
                                Container(
                                  width: 68,
                                  height: 68,
                                  decoration: const BoxDecoration(
                                    color: AppColors.unknown,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.question_mark_rounded,
                                    color: Colors.white,
                                    size: 38,
                                  ),
                                ),
                                const SizedBox(height: 18),
                                Text(
                                  l10n.sorry,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.ink,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  err == 2
                                      ? l10n.ingredientsNotFound
                                      : l10n.productNotFound,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    color: AppColors.muted,
                                    height: 1.5,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(
                                      Symbols.barcode,
                                      size: 20,
                                      color: AppColors.muted,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      barcode,
                                      style: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.ink,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          if (err != 2) ...[
                            const SizedBox(height: 20),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: Text(
                                l10n.reason,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.ink,
                                ),
                              ),
                            ),
                            _ReasonTile(number: '1', text: l10n.reason1),
                            const SizedBox(height: 8),
                            _ReasonTile(number: '2', text: l10n.reason2),
                            const SizedBox(height: 8),
                            _ReasonTile(number: '3', text: l10n.reason3),
                            const SizedBox(height: 8),
                            _ReasonTile(number: '4', text: l10n.reason4),
                          ],
                          const SizedBox(height: 24),
                          AppPrimaryButton(
                            label: l10n.takeIngredientsPicture,
                            icon: Symbols.photo_camera,
                            onPressed: () {
                              _captureIngredientsImage(context, err == 2);
                            },
                          ),
                          const SizedBox(height: 12),
                          AppSecondaryButton(
                            label: l10n.tryAgain,
                            icon: Symbols.refresh,
                            onPressed: () => context.router.popUntilRoot(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
      loading: () => const LoadingWidget(),
    );
  }
}

class _LabelBadge extends StatelessWidget {
  const _LabelBadge({required this.asset, required this.label});

  final String asset;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.halalSoft,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(asset, width: 18, height: 18),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.halalText,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class _ExpandableStatusCard extends StatelessWidget {
  const _ExpandableStatusCard({
    required this.title,
    required this.description,
    required this.status,
    this.initiallyExpanded = false,
    this.showAccentStrip = false,
  });

  final String title;
  final String description;
  final int status;
  final bool initiallyExpanded;
  final bool showAccentStrip;

  @override
  Widget build(BuildContext context) {
    final sColor = AppColors.statusColor(status);

    return AppCard(
      margin: const EdgeInsets.only(bottom: 10),
      padding: EdgeInsets.zero,
      radius: 16,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (showAccentStrip)
              Container(width: 5, color: sColor),
            Expanded(
              child: Theme(
                data: Theme.of(context).copyWith(
                  dividerColor: Colors.transparent,
                ),
                child: ExpansionTile(
                  initiallyExpanded: initiallyExpanded,
                  tilePadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                  expandedCrossAxisAlignment: CrossAxisAlignment.start,
                  title: Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.ink,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      AppStatusBadge(status: status, compact: true),
                    ],
                  ),
                  iconColor: AppColors.muted,
                  collapsedIconColor: AppColors.muted,
                  children: [
                    if (description.isNotEmpty)
                      Text(
                        description,
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppColors.muted,
                          height: 1.55,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReasonTile extends StatelessWidget {
  const _ReasonTile({required this.number, required this.text});

  final String number;
  final String text;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      radius: 16,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 28,
            height: 28,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AppColors.primarySoft,
              shape: BoxShape.circle,
            ),
            child: Text(
              number,
              style: const TextStyle(
                color: AppColors.primaryDark,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 3),
              child: Text(
                text,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.ink,
                  height: 1.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class LoadingWidget extends StatelessWidget {
  const LoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppCanvas(
        child: SafeArea(
          child: Column(
            children: [
              AppHeader(
                title: AppLocalizations.of(context)!.halalFood,
                leading: const AppBackButton(),
              ),
              const Expanded(
                child: Center(
                  child: CircularProgressIndicator(color: AppColors.primary),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
