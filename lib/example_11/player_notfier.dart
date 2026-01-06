import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'player_notfier.g.dart';

@riverpod
class PlayerNotifier extends _$PlayerNotifier {
  final List<Map<String, dynamic>> allPlayer = [
    {
      "id": 1,
      "name": "Marc-André ter Stegen",
      "shirt_number": 1,
      "position": "Goalkeeper",
      "image_url": "fcbarcelona.com",
      "contract_until": 2028,
    },
    {
      "id": 2,
      "name": "Pau Cubarsí",
      "shirt_number": 5,
      "position": "Centre-Back",
      "image_url": "fcbarcelona.com",
      "contract_until": 2029,
    },
    {
      "id": 3,
      "name": "Lamine Yamal",
      "shirt_number": 10,
      "position": "Right Winger",
      "image_url": "fcbarcelona.com",
      "contract_until": 2031,
    },
    {
      "id": 4,
      "name": "Pedri",
      "shirt_number": 8,
      "position": "Central Midfield",
      "image_url": "fcbarcelona.com",
      "contract_until": 2026,
    },
    {
      "id": 5,
      "name": "Gavi",
      "shirt_number": 6,
      "position": "Central Midfield",
      "image_url": "fcbarcelona.com",
      "contract_until": 2026,
    },
    {
      "id": 6,
      "name": "Robert Lewandowski",
      "shirt_number": 9,
      "position": "Striker",
      "image_url": "fcbarcelona.com",
      "contract_until": 2026,
    },
    {
      "id": 7,
      "name": "Ronald Araújo",
      "shirt_number": 4,
      "position": "Centre-Back",
      "image_url": "fcbarcelona.com",
      "contract_until": 2026,
    },
    {
      "id": 8,
      "name": "Frenkie de Jong",
      "shirt_number": 21,
      "position": "Central Midfield",
      "image_url": "fcbarcelona.com",
      "contract_until": 2026,
    },
  ];

  @override
  List<Map<String, dynamic>> build() {
    return allPlayer;
  }

  void search(String text) {
    if (text.isEmpty) {
      state = allPlayer;
    } else {
      final searchPlayer = allPlayer
          .where((player) => player['name']?.contains(text) ?? false)
          .toList();
      state = searchPlayer;
    }
  }
}
