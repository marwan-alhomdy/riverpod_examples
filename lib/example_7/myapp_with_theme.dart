import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../example_7/theme_provider.dart';
import 'example_7.screen.dart';

final themeProvider = NotifierProvider<ThemeProvider, ThemeMode>(
  ThemeProvider.new,
);

class MyAppWithTheme extends ConsumerWidget {
  const MyAppWithTheme({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeProvider);
    return MaterialApp(
      title: 'Flutter Riverpod',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      darkTheme: ThemeData.dark(),
      themeMode: theme,

      home: const Example7Screen(),
    );
  }
}
