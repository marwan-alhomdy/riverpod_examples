import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// ConsumerWidget هنا يعني أن هذا widget يعتمد على provider
class Example4Screen extends ConsumerWidget {
  const Example4Screen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final usersAsync = ref.watch(usersProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Users'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              ref.invalidate(usersProvider);
            },
          ),
        ],
      ),

      body: usersAsync.when(
        data: (count) => Center(child: Text(count.toString())),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) {
          log(error.toString());
          return Center(child: Text(error.toString()));
        },
      ),
    );
  }
}

final usersProvider = StreamProvider<int>(
  (ref) => Stream.periodic(const Duration(seconds: 1), (count) => count),
);
