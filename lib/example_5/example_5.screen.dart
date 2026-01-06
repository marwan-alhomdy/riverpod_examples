import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'number_notifier.dart';

// ConsumerWidget هنا يعني أن هذا widget يعتمد على provider
class Example5Screen extends ConsumerWidget {
  const Example5Screen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Example05Screen()),
            );
          },
          child: Text("Press"),
        ),
      ),
    );
  }
}

class Example05Screen extends ConsumerWidget {
  const Example05Screen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(),
      floatingActionButton: FloatingActionButton(
        onPressed: ref.read(numProvider.notifier).increment,
        child: const Icon(Icons.add),
      ),
      body: Center(
        child: Text(
          ref.watch(numProvider).toString(),
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
    );
  }
}
