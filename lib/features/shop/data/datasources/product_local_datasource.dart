import '../models/product_model.dart';

abstract interface class ProductLocalDatasource {
  Future<List<String>> getCategories(); // category.name list
  Future<List<ProductModel>> getProductsByCategory(String category);
  Future<ProductModel> toggleWish(String productId);
}

class ProductLocalDatasourceMemory implements ProductLocalDatasource {
  final List<ProductModel> _store = [
    // snack
    const ProductModel(
      id: 'p1',
      category: 'snack',
      brand: 'HBAF',
      name: '허니버터 아몬드 190g',
      price: 8900,
      imageUrl: 'https://picsum.photos/seed/snack1/600/600',
      isWished: false,
    ),
    const ProductModel(
      id: 'p2',
      category: 'snack',
      brand: 'Orion',
      name: '초코파이 정(12개)',
      price: 4800,
      imageUrl: 'https://picsum.photos/seed/snack2/600/600',
      isWished: true,
    ),

    // clothing
    const ProductModel(
      id: 'p3',
      category: 'clothing',
      brand: 'NIKE',
      name: '오프화이트 스타일 후디',
      price: 129000,
      imageUrl: 'https://picsum.photos/seed/cloth1/600/600',
      isWished: false,
    ),
    const ProductModel(
      id: 'p4',
      category: 'clothing',
      brand: 'ADIDAS',
      name: '클래식 트랙 자켓',
      price: 99000,
      imageUrl: 'https://picsum.photos/seed/cloth2/600/600',
      isWished: false,
    ),

    // accessory
    const ProductModel(
      id: 'p5',
      category: 'accessory',
      brand: 'Casio',
      name: '빈티지 디지털 워치',
      price: 59000,
      imageUrl: 'https://picsum.photos/seed/acc1/600/600',
      isWished: true,
    ),

    // beauty
    const ProductModel(
      id: 'p6',
      category: 'beauty',
      brand: 'Aesop',
      name: '핸드 워시 500ml',
      price: 47000,
      imageUrl: 'https://picsum.photos/seed/beauty1/600/600',
      isWished: false,
    ),

    // tech
    const ProductModel(
      id: 'p7',
      category: 'tech',
      brand: 'Apple',
      name: 'AirPods Pro (2nd)',
      price: 349000,
      imageUrl: 'https://picsum.photos/seed/tech1/600/600',
      isWished: false,
    ),

    // home
    const ProductModel(
      id: 'p8',
      category: 'home',
      brand: 'MUJI',
      name: '아로마 디퓨저',
      price: 69000,
      imageUrl: 'https://picsum.photos/seed/home1/600/600',
      isWished: false,
    ),
  ];

  @override
  Future<List<String>> getCategories() async {
    // 고정 6개 (원하면 store 기반으로 자동 생성도 가능)
    return const ['snack', 'clothing', 'accessory', 'beauty', 'tech', 'home'];
  }

  @override
  Future<List<ProductModel>> getProductsByCategory(String category) async {
    await Future<void>.delayed(const Duration(milliseconds: 250)); // 로딩 느낌
    return _store.where((p) => p.category == category).toList(growable: false);
  }

  @override
  Future<ProductModel> toggleWish(String productId) async {
    final idx = _store.indexWhere((p) => p.id == productId);
    if (idx < 0) throw StateError('Product not found');
    final updated = _store[idx].copyWith(isWished: !_store[idx].isWished);
    _store[idx] = updated;
    return updated;
  }
}
