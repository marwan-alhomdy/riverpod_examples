import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'player_notfier.dart';

class Example11Screen extends ConsumerWidget {
  const Example11Screen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final players = ref.watch(playerProvider);
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          spacing: 5,
          children: [
            TextField(onSubmitted: ref.read(playerProvider.notifier).search),

            Expanded(
              child: ListView.builder(
                itemCount: players.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.deepPurpleAccent,
                      child: Text(
                        players[index]['shirt_number'].toString(),
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    title: Text(players[index]['name']),
                    subtitle: Text(players[index]['position']),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
