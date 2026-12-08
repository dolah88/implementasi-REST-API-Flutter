import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/product.dart';

Future<List<Product>> fetchProducts() async {
  // Membuat alamat URL: https://dummyjson.com
  final uri = Uri.https('dummyjson.com', '/products', {'limit': '20'});

  // Mengambil data dengan batas waktu tunggu (timeout) 15 detik
  final response = await http.get(uri).timeout(const Duration(seconds: 15));

  // Jika server tidak membalas dengan status 200 OK, lempar pesan error
  if (response.statusCode != 200) {
    throw Exception('Gagal memuat data (HTTP ${response.statusCode})');
  }

  // Mengubah teks JSON menjadi Map dan mengambil list di dalam kunci 'products'
  final data = jsonDecode(response.body) as Map<String, dynamic>;
  final list = data['products'] as List;

  return list
      .map((item) => Product.fromJson(item as Map<String, dynamic>))
      .toList();
}
