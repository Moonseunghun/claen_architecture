import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/result.dart';
import '../../domain/entites/category.dart';
import '../../domain/entites/product.dart';
import '../providers/shop_provider.dart';


class ShopState {
  final List<Category> categories;
  final Category selected;
  final List<Product> products;

  const ShopState({
    required this.categories,
    required this.selected,
    required this.products,
  });

  ShopState copyWith({
    List<Category>? categories,
    Category? selected,
    List<Product>? products,
  }) {
    return ShopState(
      categories: categories ?? this.categories,
      selected: selected ?? this.selected,
      products: products ?? this.products,
    );
  }
}

class ShopNotifier extends AsyncNotifier<ShopState> {
  @override
  Future<ShopState> build() async {
    // 1) 카테고리 로딩
    final catUc = ref.watch(getCategoriesProvider);
    final catRes = await catUc();

    final categories = switch (catRes) {
      Ok(value: final c) => c,
      Err(failure: final f) => throw Exception(f.message),
    };

    final selected = categories.first;

    // 2) 선택 카테고리 상품 로딩
    final prodUc = ref.watch(getProductsByCategoryProvider);
    final prodRes = await prodUc(selected);

    final products = switch (prodRes) {
      Ok(value: final p) => p,
      Err(failure: final f) => throw Exception(f.message),
    };

    return ShopState(categories: categories, selected: selected, products: products);
  }

  Future<void> selectCategory(Category category) async {
    // UX: 탭 눌렀을 때 로딩 표시
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      final prodUc = ref.read(getProductsByCategoryProvider);
      final res = await prodUc(category);

      final products = switch (res) {
        Ok(value: final p) => p,
        Err(failure: final f) => throw Exception(f.message),
      };

      // 기존 카테고리 목록은 유지
      final current = this.state.value;
      final categories = current?.categories ?? const <Category>[];

      return ShopState(categories: categories, selected: category, products: products);
    });
  }

  Future<void> toggleWish(String productId) async {
    final uc = ref.read(toggleWishProductProvider);
    final res = await uc(productId);

    switch (res) {
      case Ok(value: final updated):
        final current = state.value;
        if (current == null) return;

        final newProducts = [
          for (final p in current.products) if (p.id == updated.id) updated else p
        ];
        state = AsyncData(current.copyWith(products: newProducts));
      case Err(failure: final f):
        state = AsyncError(Exception(f.message), StackTrace.current);
    }
  }
}
