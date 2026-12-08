import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/post.dart';

Future<List<Post>> fetchPosts() async {
  final uri = Uri.https('typicode.com', '/posts');
  final response = await http.get(uri).timeout(const Duration(seconds: 15));

  if (response.statusCode != 200) {
    throw Exception('Gagal memuat artikel (HTTP ${response.statusCode})');
  }

  // Perbedaan utama: Root JSON langsung berupa List/Array, bukan Map/Object
  final list = jsonDecode(response.body) as List;
  return list
      .map((item) => Post.fromJson(item as Map<String, dynamic>))
      .toList();
}
