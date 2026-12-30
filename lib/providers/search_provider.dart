import 'package:halal_food/providers/search_query_notifier.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:halal_food/db/database_helper.dart';

part 'search_provider.g.dart';

@riverpod
Future<List> filteredAdditives(FilteredAdditivesRef ref) async {
  final query = ref.watch(searchQueryNotifierProvider);
  final additivesList = await DBHelper().getAdditives();


  if (query.isEmpty) {
    return additivesList;
  } else {
    return additivesList.where((additive) => additive.eNumber.toLowerCase().contains(query.toLowerCase())).toList();
  }
}