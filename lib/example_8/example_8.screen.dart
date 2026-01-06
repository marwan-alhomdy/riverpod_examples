import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'info.module.dart';
import 'info_provider.dart';

final infoProvider = NotifierProvider<InfoProvider, Info>(() => InfoProvider());

class Example8Screen extends ConsumerWidget {
  const Example8Screen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // get all info
    final info = ref.watch(infoProvider);

    // get name
    final name = ref.watch(infoProvider.select((info) => info.name));

    // get address
    final address = ref.watch(infoProvider.select((info) => info.address));

    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 20,
          children: [
            FlutterLogo(size: 100),
            TextField(
              onSubmitted: (value) =>
                  ref.watch(infoProvider.notifier).updateName(value),
            ),
            TextField(
              onSubmitted: (value) =>
                  ref.watch(infoProvider.notifier).updateAddress(value),
            ),

            Text(info.name),
            Text(info.address),
            Divider(),
            Text(name),
            Text(address),
          ],
        ),
      ),
    );
  }
}
