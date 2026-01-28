import '../../../../core/result.dart';
import '../entites/category.dart';
import '../entites/product.dart';

abstract interface class ProductRepository {
  Future<Result<List<Category>>> getCategories();
  Future<Result<List<Product>>> getProductsByCategory(Category category);
  Future<Result<Product>> toggleWish(String productId);
}
