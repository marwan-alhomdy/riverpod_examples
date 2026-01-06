import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'navigation_notfier.g.dart';

@riverpod
class NavigationNotifier extends _$NavigationNotifier {
  @override
  int build() => 0;

  void chnageIndex(int index) {
    state = index;
  }
}
