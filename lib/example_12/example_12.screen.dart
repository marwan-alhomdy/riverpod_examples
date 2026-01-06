import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'navigation_notfier.dart';

class Example12Screen extends ConsumerWidget {
  const Example12Screen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBarWidget(),
      body: IndexedStack(
        index: ref.watch(navigationProvider),
        children: [
          Container(
            color: Colors.red,
            child: Center(child: const Text('Home')),
          ),
          Container(
            color: Colors.green,
            child: Center(child: const Text('Search')),
          ),
          Container(
            color: Colors.blue,
            child: Center(child: const Text('Profile')),
          ),
        ],
      ),
    );
  }
}

class BottomNavigationBarWidget extends ConsumerWidget {
  const BottomNavigationBarWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return BottomNavigationBar(
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
      ],
      currentIndex: ref.watch(navigationProvider),
      onTap: ref.read(navigationProvider.notifier).chnageIndex,
    );
  }
}
