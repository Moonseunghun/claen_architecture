import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/product_local_datasource.dart';
import '../../domain/repositories/product_repository.dart';
import '../../domain/repositories/product_repository_impl.dart';
import '../../domain/usecase/get_categories.dart';
import '../../domain/usecase/get_products_by_category.dart';
import '../../domain/usecase/toggle_wish_product.dart';
import '../state/shop_notifier.dart';


// datasource
final productLocalDatasourceProvider = Provider<ProductLocalDatasource>((ref) {
  return ProductLocalDatasourceMemory();
});

// repository
final productRepositoryProvider = Provider<ProductRepository>((ref) {
  return ProductRepositoryImpl(ref.watch(productLocalDatasourceProvider));
});

// usecases
final getCategoriesProvider =
Provider((ref) => GetCategories(ref.watch(productRepositoryProvider)));
final getProductsByCategoryProvider =
Provider((ref) => GetProductsByCategory(ref.watch(productRepositoryProvider)));
final toggleWishProductProvider =
Provider((ref) => ToggleWishProduct(ref.watch(productRepositoryProvider)));

// notifier
final shopNotifierProvider =
AsyncNotifierProvider<ShopNotifier, ShopState>(ShopNotifier.new);
