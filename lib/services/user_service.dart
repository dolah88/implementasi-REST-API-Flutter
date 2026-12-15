import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/user_profile.dart';

Future<List<UserProfile>> fetchUsers() async {
  final uri = Uri.https('randomuser.me', '/api/', {'results': '15'});
  final response = await http.get(uri).timeout(const Duration(seconds: 15));

  if (response.statusCode != 200) {
    throw Exception(
      'Gagal memuat profil pengguna (HTTP ${response.statusCode})',
    );
  }

  final data = jsonDecode(response.body) as Map<String, dynamic>;
  final results = data['results'] as List;

  return results
      .map((item) => UserProfile.fromJson(item as Map<String, dynamic>))
      .toList();
}
