import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// هنا نستخدم Provider لwatch newProvider
final newProvider = Provider.family<String, String>((ref, name) {
  final age = ref.watch(ageProvider);
  return "$name $age";
});

// هنا نستخدم Provider لوضع قيمة
final ageProvider = Provider((ref) => 25);

// ConsumerWidget هنا يعني أن هذا widget يعتمد على provider
class Example6Screen extends ConsumerWidget {
  const Example6Screen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Text(
          // هنا نستخدم ref لwatch newProvider
          ref.watch(newProvider("mohammed")),
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
    );
  }
}
