import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'welcome_notifier.g.dart';

@riverpod
class WelcomeNotifier extends _$WelcomeNotifier {
  @override
  int build() => 0;

  void setCurrentPage(int current) {
    state = current;
  }
}
