import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'users_notifier.dart';

// ConsumerWidget هنا يعني أن هذا widget يعتمد على provider
class Example3Screen extends ConsumerWidget {
  const Example3Screen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final users = ref.watch(usersProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Users'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: ref.read(usersProvider.notifier).getUsers,
          ),
        ],
      ),

      body: users.when(
        data: (users) => RefreshIndicator(
          onRefresh: () async {
            ref.read(usersProvider.notifier).getUsers();
          },
          child: ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, index) {
              final user = users[index];
              return ListTile(
                leading: CircleAvatar(
                  child: Text(user.name?.substring(0, 1) ?? ""),
                ),
                title: Text(user.name ?? "---"),
                subtitle: Text(user.email ?? "---"),
              );
            },
          ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) {
          return Center(child: Text(error.toString()));
        },
      ),
    );
  }
}
