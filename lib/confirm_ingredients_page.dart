import 'dart:io';

import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';
import 'package:halal_food/app_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:halal_food/l10n/app_localizations.dart';
import 'package:halal_food/providers/result_provider.dart';
import 'package:halal_food/providers/save_ingredients_provider.dart';
import 'package:halal_food/providers/upload_ingredients_provider.dart';
import 'package:halal_food/theme/app_theme.dart';
import 'package:intl/intl.dart' as intl;
import 'package:material_symbols_icons/symbols.dart';

@RoutePage()
class ConfirmIngredientsPage extends ConsumerStatefulWidget {
  final String barcode;
  final String lang;
  final File image;
  final dynamic productName;

  const ConfirmIngredientsPage({
    super.key,
    required this.barcode,
    required this.lang,
    required this.image,
    required this.productName,
  });

  @override
  ConsumerState<ConfirmIngredientsPage> createState() =>
      _ConfirmIngredientsPageState();
}

class _ConfirmIngredientsPageState
    extends ConsumerState<ConfirmIngredientsPage> {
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
    final AsyncValue<String?> ingredients = ref.watch(
      uploadIngredientsProvider(
        widget.barcode,
        widget.lang,
        widget.image,
        widget.productName,
      ),
    );
    final saveState = ref.watch(saveIngredientsProvider);
    final l10n = AppLocalizations.of(context)!;

    return ingredients.when(
      data: (data) {
        if (data != null && _textFieldController.text.isEmpty) {
          _textFieldController.text = data;
          _updateTextDirection(data);
        }

        return Scaffold(
          body: AppCanvas(
            child: SafeArea(
              child: Column(
                children: [
                  AppHeader(
                    title: l10n.confirmIngredients,
                    leading: const AppBackButton(),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          SizedBox(
                            height: 280,
                            child: TextField(
                              controller: _textFieldController,
                              maxLines: null,
                              expands: true,
                              keyboardType: TextInputType.multiline,
                              textAlignVertical: TextAlignVertical.top,
                              textDirection: _textDirection,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                                color: AppColors.ink,
                                height: 1.65,
                              ),
                              decoration: const InputDecoration(
                                contentPadding: EdgeInsets.all(16),
                              ),
                              onChanged: _updateTextDirection,
                            ),
                          ),
                          const SizedBox(height: 24),
                          saveState.when(
                            data: (_) => AppPrimaryButton(
                              label: l10n.save,
                              icon: Symbols.check,
                              onPressed: () async {
                                if (_textFieldController.text.isNotEmpty) {
                                  await ref
                                      .read(saveIngredientsProvider.notifier)
                                      .save(
                                        widget.barcode,
                                        widget.lang,
                                        _textFieldController.text,
                                      );

                                  if (context.mounted) {
                                    ref.invalidate(productProvider);
                                    context.router.replace(
                                      ResultRoute(barcode: widget.barcode),
                                    );
                                  }
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(l10n.ingredientsTextError),
                                    ),
                                  );
                                }
                              },
                            ),
                            loading: () => const Center(
                              child: CircularProgressIndicator(
                                color: AppColors.primary,
                              ),
                            ),
                            error: (err, _) => AppCard(
                              color: AppColors.haramSoft,
                              borderColor: AppColors.haram,
                              child: Text(
                                'Error: $err',
                                style: const TextStyle(
                                  color: AppColors.haramText,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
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
      error: (err, _) {
        return Scaffold(
          body: AppCanvas(
            child: SafeArea(
              child: Column(
                children: [
                  AppHeader(
                    title: l10n.error,
                    leading: const AppBackButton(),
                  ),
                  Expanded(
                    child: Center(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(20),
                        child: AppCard(
                          color: AppColors.haramSoft,
                          borderColor: AppColors.haram,
                          radius: 24,
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 60,
                                height: 60,
                                decoration: const BoxDecoration(
                                  color: AppColors.haram,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.close_rounded,
                                  color: Colors.white,
                                  size: 32,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                l10n.sorry,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.haramText,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                l10n.errorOccurred,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 15,
                                  color: AppColors.ink,
                                  height: 1.55,
                                ),
                              ),
                            ],
                          ),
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
      loading: () {
        return Scaffold(
          body: AppCanvas(
            child: SafeArea(
              child: Column(
                children: [
                  AppHeader(
                    title: l10n.confirmIngredients,
                    leading: const AppBackButton(),
                  ),
                  const Expanded(
                    child: Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
