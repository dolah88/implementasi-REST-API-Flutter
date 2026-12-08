import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  late Future<Map<String, dynamic>> weatherFuture;

  Future<Map<String, dynamic>> fetchWeather() async {
    // Koordinat contoh Semarang sesuai slide 20
    final uri = Uri.https('https://open-meteo.com', '/v1/forecast', {
      'latitude': '-6.99',
      'longitude': '110.42',
      'current': 'temperature_2m,relative_humidity_2m',
      'timezone': 'Asia/Jakarta',
    });

    final response = await http.get(uri).timeout(const Duration(seconds: 15));
    if (response.statusCode != 200) {
      throw Exception('Gagal memuat cuaca (HTTP ${response.statusCode})');
    }

    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  @override
  void initState() {
    super.initState();
    weatherFuture = fetchWeather();
  }

  void reload() {
    setState(() {
      weatherFuture = fetchWeather();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cuaca Saat Ini'),
        actions: [
          IconButton(onPressed: reload, icon: const Icon(Icons.refresh)),
        ],
      ),
      body: FutureBuilder<Map<String, dynamic>>(
        future: weatherFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: ElevatedButton(
                onPressed: reload,
                child: const Text('Gagal memuat cuaca. Coba lagi'),
              ),
            );
          }

          final data = snapshot.data!;
          final current = data['current'] as Map<String, dynamic>;
          final units = data['current_units'] as Map<String, dynamic>;

          final temp = current['temperature_2m'];
          final tempUnit = units['temperature_2m'];
          final humidity = current['relative_humidity_2m'];
          final humidityUnit = units['relative_humidity_2m'];
          final time = current['time'];

          return Center(
            child: Card(
              margin: const EdgeInsets.all(24),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.wb_sunny, size: 64, color: Colors.orange),
                    const SizedBox(height: 16),
                    Text(
                      '$temp $tempUnit',
                      style: const TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text('Kelembapan: $humidity $humidityUnit'),
                    const SizedBox(height: 4),
                    Text(
                      'Waktu: $time',
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
