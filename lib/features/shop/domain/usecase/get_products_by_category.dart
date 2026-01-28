import '../../../../core/result.dart';

import '../entites/category.dart';
import '../entites/product.dart';
import '../repositories/product_repository.dart';

class GetProductsByCategory {
  final ProductRepository repo;
  GetProductsByCategory(this.repo);

  Future<Result<List<Product>>> call(Category category) =>
      repo.getProductsByCategory(category);
}
