import 'dart:convert';

import 'package:http/http.dart' as http;

import 'user.module.dart';

class ApiService {
  String endpoint = "https://jsonplaceholder.typicode.com/users";

  Future<List<User>> getUsers() async {
    try {
      final response = await http.get(Uri.parse(endpoint));
      if (response.statusCode == 200) {
        final List result = json.decode(response.body);
        return result.map((e) => User.fromJson(e)).toList();
      } else {
        throw Exception(response.reasonPhrase);
      }
    } catch (e) {
      rethrow;
    }
  }
}
