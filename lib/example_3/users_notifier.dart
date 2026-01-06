import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'api_service.dart';
import 'user.module.dart';

final apiServiceProvider = Provider((ref) => ApiService());

final usersProvider = AsyncNotifierProvider<UsersNotifier, List<User>>(
  UsersNotifier.new,
);

class UsersNotifier extends AsyncNotifier<List<User>> {
  @override
  Future<List<User>> build() async {
    // تحميل أولي
    return await ref.read(apiServiceProvider).getUsers();
  }

  Future<void> getUsers() async {
    state = const AsyncValue.loading();
    try {
      final users = await ref.read(apiServiceProvider).getUsers();
      state = AsyncValue.data(users);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
