import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class PostFormPage extends StatefulWidget {
  const PostFormPage({super.key});

  @override
  State<PostFormPage> createState() => _PostFormPageState();
}

class _PostFormPageState extends State<PostFormPage> {
  final titleController = TextEditingController();
  final bodyController = TextEditingController();
  bool isLoading = false;
  String? resultMessage;

  Future<void> submitPost() async {
    if (titleController.text.isEmpty || bodyController.text.isEmpty) return;

    setState(() {
      isLoading = true;
      resultMessage = null;
    });

    try {
      final response = await http.post(
        Uri.https('https://typicode.com', '/posts'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'title': titleController.text,
          'body': bodyController.text,
          'userId': 1,
        }),
      );

      // Status 201 Created menandakan data berhasil dibuat di server
      if (response.statusCode != 201) {
        throw Exception('Gagal mengirim (HTTP ${response.statusCode})');
      }

      final created = jsonDecode(response.body);
      setState(() {
        resultMessage =
            'Berhasil dikirim! ID baru dari server: ${created['id']}';
        titleController.clear();
        bodyController.clear();
      });
    } catch (e) {
      setState(() {
        resultMessage = 'Terjadi kesalahan: $e';
      });
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    bodyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Buat Artikel (POST)')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: 'Judul Artikel',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: bodyController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Isi Artikel',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              // Tombol dinonaktifkan (null) saat isLoading == true
              onPressed: isLoading ? null : submitPost,
              child: isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Simpan & Kirim'),
            ),
            if (resultMessage != null) ...[
              const SizedBox(height: 20),
              Card(
                color: Colors.teal.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(resultMessage!),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
