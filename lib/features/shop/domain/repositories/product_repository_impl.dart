import '../../../../core/failure.dart';
import '../../../../core/result.dart';

import '../../data/datasources/product_local_datasource.dart';
import '../../domain/repositories/product_repository.dart';
import '../entites/category.dart';
import '../entites/product.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductLocalDatasource local;
  ProductRepositoryImpl(this.local);

  @override
  Future<Result<List<Category>>> getCategories() async {
    try {
      final names = await local.getCategories();
      final categories = names
          .map((n) => Category.values.firstWhere((c) => c.name == n))
          .toList();
      return Ok(categories);
    } catch (_) {
      return Err(const UnexpectedFailure());
    }
  }

  @override
  Future<Result<List<Product>>> getProductsByCategory(Category category) async {
    try {
      final models = await local.getProductsByCategory(category.name);
      return Ok(models.map((m) => m.toEntity()).toList());
    } catch (_) {
      return Err(const UnexpectedFailure());
    }
  }

  @override
  Future<Result<Product>> toggleWish(String productId) async {
    try {
      final model = await local.toggleWish(productId);
      return Ok(model.toEntity());
    } catch (_) {
      return Err(const UnexpectedFailure());
    }
  }
}
