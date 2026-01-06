import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'info.module.dart';

final infoConfigProvider = Provider<Info>(
  (ref) => Info(name: "marawn", address: "yemen"),
);

class InfoProvider extends Notifier<Info> {
  InfoProvider();

  @override
  Info build() {
    return ref.watch(infoConfigProvider);
  }

  void updateName(String name) {
    state = state.copyWith(name: name);
  }

  void updateAddress(String address) {
    state = state.copyWith(address: address);
  }

  void changeInfo({required String name, required String address}) {
    state = state.copyWith(name: name, address: address);
  }
}
