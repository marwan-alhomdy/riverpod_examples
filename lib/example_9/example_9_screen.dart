import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'example_9_screen.g.dart';

// @riverpod
// String name(Ref ref) => "ali";

@Riverpod(keepAlive: true)
String name(Ref ref) => "marwan";

class Example9Screen extends ConsumerWidget {
  const Example9Screen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final name = ref.watch(nameProvider);
    return Scaffold(
      appBar: AppBar(),
      body: Center(child: Text(name)),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}
