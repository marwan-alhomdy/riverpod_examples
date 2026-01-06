import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'myapp_with_theme.dart';

class Example7Screen extends ConsumerWidget {
  const Example7Screen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeProvider);
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Switch(
          value: theme == ThemeMode.light,
          onChanged: (_) {
            ref.read(themeProvider.notifier).changeTheme();
          },
        ),
      ),
    );
  }
}
