import 'package:flutter/material.dart';

import '../models/product.dart';
import '../services/product_service.dart';

class CatalogPage extends StatefulWidget {
  const CatalogPage({super.key});

  @override
  State<CatalogPage> createState() => _CatalogPageState();
}

class _CatalogPageState extends State<CatalogPage> {
  late Future<List<Product>> products;
  String searchQuery = ''; // Menyimpan kata kunci pencarian

  @override
  void initState() {
    super.initState();
    products = fetchProducts();
  }

  Future<void> reload() async {
    setState(() {
      products = fetchProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Katalog Produk'),
        actions: [
          IconButton(
            onPressed: reload,
            icon: const Icon(Icons.refresh),
            tooltip: 'Muat ulang',
          ),
        ],
      ),
      body: Column(
        children: [
          // Kolom Pencarian (Search Bar)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Cari nama produk...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
                isDense: true,
              ),
              onChanged: (value) {
                setState(() {
                  searchQuery = value.toLowerCase();
                });
              },
            ),
          ),
          // Daftar Produk
          Expanded(
            child: FutureBuilder<List<Product>>(
              future: products,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('Tidak dapat memuat data.'),
                        const SizedBox(height: 12),
                        ElevatedButton(
                          onPressed: reload,
                          child: const Text('Coba lagi'),
                        ),
                      ],
                    ),
                  );
                }

                // Filter produk berdasarkan kata kunci pencarian
                final allItems = snapshot.data ?? [];
                final filteredItems = allItems
                    .where(
                      (item) => item.title.toLowerCase().contains(searchQuery),
                    )
                    .toList();

                if (filteredItems.isEmpty) {
                  return const Center(child: Text('Produk tidak ditemukan'));
                }

                // RefreshIndicator memungkinkan tarik layar ke bawah untuk refresh
                return RefreshIndicator(
                  onRefresh: reload,
                  child: productGrid(filteredItems),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget productGrid(List<Product> items) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 240,
        mainAxisExtent: 225,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) => productCard(items[index]),
    );
  }

  Widget productCard(Product item) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => Scaffold(
                appBar: AppBar(title: Text(item.title)),
                body: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.network(
                        item.thumbnail,
                        height: 200,
                        errorBuilder: (_, __, ___) =>
                            const Icon(Icons.broken_image, size: 100),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        item.title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'USD ${item.price.toStringAsFixed(2)}',
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Center(
                  child: Image.network(
                    item.thumbnail,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) =>
                        const Icon(Icons.broken_image, size: 48),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                item.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 4),
              Text(
                'USD ${item.price.toStringAsFixed(2)}',
                style: const TextStyle(color: Colors.teal),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
