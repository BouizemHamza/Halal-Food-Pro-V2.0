import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'search_query_notifier.g.dart';

@riverpod
class SearchQueryNotifier extends _$SearchQueryNotifier {
  @override
  String build() => '';

  void setSearchQuery(String query) {
    state = query;
  }
}
