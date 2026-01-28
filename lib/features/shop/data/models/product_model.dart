

import '../../domain/entites/category.dart';
import '../../domain/entites/product.dart';

class ProductModel {
  final String id;
  final String category; // 저장/전송용 문자열
  final String brand;
  final String name;
  final int price;
  final String imageUrl;
  final bool isWished;

  const ProductModel({
    required this.id,
    required this.category,
    required this.brand,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.isWished,
  });

  Product toEntity() => Product(
    id: id,
    category: Category.values.firstWhere((c) => c.name == category),
    brand: brand,
    name: name,
    price: price,
    imageUrl: imageUrl,
    isWished: isWished,
  );

  static ProductModel fromEntity(Product e) => ProductModel(
    id: e.id,
    category: e.category.name,
    brand: e.brand,
    name: e.name,
    price: e.price,
    imageUrl: e.imageUrl,
    isWished: e.isWished,
  );

  ProductModel copyWith({bool? isWished}) => ProductModel(
    id: id,
    category: category,
    brand: brand,
    name: name,
    price: price,
    imageUrl: imageUrl,
    isWished: isWished ?? this.isWished,
  );
}
