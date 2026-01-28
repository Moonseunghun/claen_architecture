import '../../../../core/result.dart';
import '../entites/product.dart';
import '../repositories/product_repository.dart';

class ToggleWishProduct {
  final ProductRepository repo;
  ToggleWishProduct(this.repo);

  Future<Result<Product>> call(String productId) => repo.toggleWish(productId);
}
