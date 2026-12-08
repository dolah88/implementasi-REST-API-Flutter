class Product {
  final int id;
  final String title;
  final String thumbnail;
  final double price;

  const Product({
    required this.id,
    required this.title,
    required this.thumbnail,
    required this.price,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      title: json['title'] as String,
      thumbnail: json['thumbnail'] as String,
      // Menggunakan num.toDouble agar harga berupa angka bulat maupun desimal tetap aman diproses
      price: (json['price'] as num).toDouble(),
    );
  }
}
