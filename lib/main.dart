import 'package:flutter/material.dart';

import 'screens/catalog_page.dart';
import 'screens/article_page.dart';
import 'screens/weather_page.dart';
import 'screens/post_form_page.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      home: const MainNavigation(),
    ),
  );
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int currentIndex = 0;

  final List<Widget> pages = const [
    CatalogPage(),
    ArticlePage(),
    WeatherPage(),
    PostFormPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: (index) {
          setState(() => currentIndex = index);
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.store), label: 'Katalog'),
          NavigationDestination(icon: Icon(Icons.article), label: 'Artikel'),
          NavigationDestination(icon: Icon(Icons.cloud), label: 'Cuaca'),
          NavigationDestination(icon: Icon(Icons.send), label: 'POST'),
        ],
      ),
    );
  }
}
