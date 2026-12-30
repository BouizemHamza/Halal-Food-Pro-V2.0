import 'package:auto_route/auto_route.dart';
import 'package:halal_food/l10n/app_localizations.dart';
import 'package:halal_food/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:halal_food/providers/search_provider.dart';
import 'package:halal_food/providers/search_query_notifier.dart';
import 'package:material_symbols_icons/symbols.dart';

@RoutePage()
class SearchPage extends ConsumerStatefulWidget {
  const SearchPage({super.key});

  @override
  ConsumerState<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends ConsumerState<SearchPage> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filteredAdditives = ref.watch(filteredAdditivesProvider);
    final String langCode = Localizations.localeOf(context).languageCode;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: AppCanvas(
        child: SafeArea(
          child: Column(
            children: [
              AppHeader(
                title: l10n.productAdditives,
                leading: const AppBackButton(),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
                child: TextField(
                  controller: _searchController,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(
                    fontSize: 15,
                    color: AppColors.ink,
                    fontWeight: FontWeight.w600,
                  ),
                  decoration: InputDecoration(
                    hintText: l10n.searchAdditives,
                    prefixIcon: const Icon(
                      Symbols.search,
                      color: AppColors.muted,
                      size: 22,
                    ),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(
                              Icons.close_rounded,
                              color: AppColors.muted,
                              size: 20,
                            ),
                            onPressed: () {
                              _searchController.clear();
                              ref
                                  .read(searchQueryNotifierProvider.notifier)
                                  .setSearchQuery('');
                              setState(() {});
                            },
                          )
                        : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(999),
                      borderSide: const BorderSide(
                        color: AppColors.border,
                        width: 1.2,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(999),
                      borderSide: const BorderSide(
                        color: AppColors.border,
                        width: 1.2,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(999),
                      borderSide: const BorderSide(
                        color: AppColors.primary,
                        width: 1.6,
                      ),
                    ),
                  ),
                  onChanged: (value) {
                    setState(() {});
                    ref
                        .read(searchQueryNotifierProvider.notifier)
                        .setSearchQuery(value);
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      AppStatusBadge(status: 1, label: l10n.halal, compact: true),
                      AppStatusBadge(status: 2, label: l10n.haram, compact: true),
                      AppStatusBadge(
                        status: 3,
                        label: l10n.mushbooh,
                        compact: true,
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: filteredAdditives.when(
                  data: (data) {
                    if (data.isEmpty) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: AppCard(
                            color: AppColors.unknownSoft,
                            padding: const EdgeInsets.all(24),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 52,
                                  height: 52,
                                  decoration: const BoxDecoration(
                                    color: AppColors.unknown,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.search_off_rounded,
                                    color: Colors.white,
                                    size: 28,
                                  ),
                                ),
                                const SizedBox(height: 14),
                                Text(
                                  l10n.additiveNotFound,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: AppColors.ink,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }

                    return Scrollbar(
                      thickness: 6,
                      radius: const Radius.circular(999),
                      child: ListView.builder(
                        padding: const EdgeInsets.fromLTRB(20, 2, 20, 24),
                        itemCount: data.length,
                        itemBuilder: (context, index) {
                          final item = data[index];
                          final description =
                              (item.description[langCode] ??
                                      item.description['en'] ??
                                      '')
                                  .toString();

                          return AppCard(
                            margin: const EdgeInsets.only(bottom: 10),
                            padding: EdgeInsets.zero,
                            radius: 16,
                            child: Theme(
                              data: Theme.of(context).copyWith(
                                dividerColor: Colors.transparent,
                              ),
                              child: ExpansionTile(
                                tilePadding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 4,
                                ),
                                childrenPadding:
                                    const EdgeInsets.fromLTRB(16, 0, 16, 14),
                                expandedCrossAxisAlignment:
                                    CrossAxisAlignment.start,
                                title: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        item.eNumber,
                                        style: const TextStyle(
                                          color: AppColors.ink,
                                          fontSize: 17,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    AppStatusBadge(
                                      status: item.status,
                                      compact: true,
                                    ),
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
                          );
                        },
                      ),
                    );
                  },
                  loading: () => const Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  ),
                  error: (error, stack) => Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        'Error: $error',
                        style: const TextStyle(color: AppColors.haramText),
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
  }
}
