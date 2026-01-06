import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'conter_notfier.g.dart';

@riverpod
class CounterNotifier extends _$CounterNotifier {
  @override
  int build() => 0;

  void increment() {
    state++;
  }

  void decrement() {
    state--;
  }
}
