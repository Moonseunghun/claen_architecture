import 'category.dart';

class Product {
  final String id;
  final Category category;
  final String brand;
  final String name;
  final int price; // KRW
  final String imageUrl; // demo용
  final bool isWished;

  const Product({
    required this.id,
    required this.category,
    required this.brand,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.isWished,
  });

  Product copyWith({
    String? brand,
    String? name,
    int? price,
    String? imageUrl,
    bool? isWished,
    Category? category,
  }) {
    return Product(
      id: id,
      category: category ?? this.category,
      brand: brand ?? this.brand,
      name: name ?? this.name,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      isWished: isWished ?? this.isWished,
    );
  }
}
