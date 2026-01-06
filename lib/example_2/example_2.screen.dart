import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// ConsumerWidget هنا يعني أن هذا widget يعتمد على provider
class Example2Screen extends ConsumerWidget {
  const Example2Screen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(),
      floatingActionButton: FloatingActionButton(
        onPressed: ref.read(ageProvider.notifier).increment,
        child: const Icon(Icons.add),
      ),
      body: Center(
        child: Text(
          ref.watch(ageProvider).toString(),
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
    );
  }
}

class AgeNotifier extends Notifier<int> {
  @override
  int build() => 25;

  void increment() {
    state++;
  }
}

final ageProvider = NotifierProvider<AgeNotifier, int>(AgeNotifier.new);
