import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:halal_food/providers/selected_ingredients_lang_provider.dart';
import 'package:halal_food/theme/app_theme.dart';

class SelectBoxWidget extends ConsumerWidget {
  SelectBoxWidget({super.key});

  final List<String> languages = [
    'English',
    'Deutsch',
    'Français',
    'Español',
    'العربية',
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedValue = ref.watch(selectedIngredientsLangProvider);

    return AppCard(
      radius: 16,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selectedValue,
          isExpanded: true,
          borderRadius: BorderRadius.circular(16),
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            color: AppColors.muted,
            size: 26,
          ),
          style: const TextStyle(
            fontFamily: 'NotoSans',
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: AppColors.ink,
          ),
          items: languages.map((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value),
            );
          }).toList(),
          onChanged: (newValue) => ref
              .read(selectedIngredientsLangProvider.notifier)
              .setLanguage(newValue!),
        ),
      ),
    );
  }
}
