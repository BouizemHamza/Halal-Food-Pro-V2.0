import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';
import 'package:halal_food/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:halal_food/app_router.dart';
import 'package:halal_food/providers/selected_ingredients_lang_provider.dart';
import 'package:halal_food/select_box_widget.dart';
import 'package:halal_food/theme/app_theme.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:intl/intl.dart' as intl;
import 'dart:io';

@RoutePage()
class IngredientsImagePreviewPage extends ConsumerStatefulWidget {
  final String barcode;
  final File image;
  final bool noIngredients;

  const IngredientsImagePreviewPage({
    super.key,
    required this.barcode,
    required this.image,
    required this.noIngredients,
  });

  @override
  ConsumerState<IngredientsImagePreviewPage> createState() =>
      _IngredientsImagePreviewPageState();
}

class _IngredientsImagePreviewPageState
    extends ConsumerState<IngredientsImagePreviewPage> {
  final TextEditingController _textFieldController = TextEditingController();
  TextDirection? _textDirection;

  void _updateTextDirection(String text) {
    setState(() {
      _textDirection = text.isEmpty
          ? null
          : (intl.Bidi.hasAnyRtl(text) ? TextDirection.rtl : TextDirection.ltr);
    });
  }

  @override
  void dispose() {
    _textFieldController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final String? lang = ref.watch(selectedIngredientsLangProvider);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: AppCanvas(
        child: SafeArea(
          child: Column(
            children: [
              AppHeader(
                title: l10n.ingredientsImagePreview,
                leading: const AppBackButton(),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Dark rounded preview frame matching 11-ingredients-photo.png
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.scannerDark,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.file(
                            widget.image,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      const SizedBox(height: 22),
                      Text(
                        l10n.ingredientsLang,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: AppColors.ink,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const SelectBoxWidget(),
                      if (!widget.noIngredients) ...[
                        const SizedBox(height: 18),
                        Text(
                          l10n.enterProductName,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: AppColors.ink,
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _textFieldController,
                          textDirection: _textDirection,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: AppColors.ink,
                          ),
                          decoration: InputDecoration(
                            hintText: l10n.enterProductName,
                          ),
                          onChanged: _updateTextDirection,
                        ),
                      ],
                      const SizedBox(height: 24),
                      AppPrimaryButton(
                        label: l10n.uploadIngredientsImage,
                        icon: Symbols.upload,
                        onPressed: () {
                          if (!widget.noIngredients &&
                              _textFieldController.text.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(l10n.productNameError)),
                            );
                          } else if (!widget.noIngredients) {
                            context.router.replace(
                              ConfirmIngredientsRoute(
                                barcode: widget.barcode,
                                lang: lang!,
                                image: widget.image,
                                productName: _textFieldController.text,
                              ),
                            );
                          } else {
                            context.router.replace(
                              ConfirmIngredientsRoute(
                                barcode: widget.barcode,
                                lang: lang!,
                                image: widget.image,
                                productName: null,
                              ),
                            );
                          }
                        },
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
  }
}
