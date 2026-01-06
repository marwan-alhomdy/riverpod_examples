import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';

class NumberNotifier extends Notifier<int> {
  KeepAliveLink? _keepAlive;

  @override
  int build() {
    ref.onDispose(() {
      print("dispose");
    });
    return 25;
  }

  void increment() {
    state++;
    if (state >= 60) {
      ref.invalidateSelf();
    } else if (state >= 50) {
      _keepAlive?.close();
      _keepAlive = null;
    } else if (state >= 40) {
      _keepAlive ??= ref.keepAlive();
    }
  }
}

final numProvider = NotifierProvider.autoDispose<NumberNotifier, int>(
  NumberNotifier.new,
);
