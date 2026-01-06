import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'conter_notfier.dart';

// ConsumerWidget هنا يعني أن هذا widget يعتمد على provider
class Example10Screen extends ConsumerWidget {
  const Example10Screen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Row(
          spacing: 10,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton.filledTonal(
              onPressed: ref.read(counterProvider.notifier).decrement,
              icon: const Icon(Icons.remove),
            ),
            Text(
              ref.watch(counterProvider).toString(),
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            IconButton.filledTonal(
              onPressed: ref.read(counterProvider.notifier).increment,
              icon: const Icon(Icons.add),
            ),
          ],
        ),
      ),
    );
  }
}
