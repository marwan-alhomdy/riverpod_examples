import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// ConsumerWidget هنا يعني أن هذا widget يعتمد على provider
class Example1Screen extends ConsumerWidget {
  const Example1Screen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Text(
          // هنا نستخدم ref لwatch newProvider
          ref.watch(newProvider),
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
    );
  }
}

// هنا نستخدم Provider لwatch newProvider
final newProvider = Provider((ref) {
  final age = ref.watch(ageProvider);
  return "Marawn $age";
});

// هنا نستخدم Provider لوضع قيمة
final ageProvider = Provider((ref) => 25);
