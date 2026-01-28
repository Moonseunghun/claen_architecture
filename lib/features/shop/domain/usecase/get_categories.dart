import '../../../../core/result.dart';
import '../entites/category.dart';
import '../repositories/product_repository.dart';

class GetCategories {
  final ProductRepository repo;
  GetCategories(this.repo);

  Future<Result<List<Category>>> call() => repo.getCategories();
}
