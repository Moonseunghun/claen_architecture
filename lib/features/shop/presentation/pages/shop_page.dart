import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


import '../providers/shop_provider.dart';
import '../widgets/category_tabs.dart';
import '../widgets/product_card.dart';

class ShopPage extends ConsumerWidget {
  const ShopPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncState = ref.watch(shopNotifierProvider);
    final notifier = ref.read(shopNotifierProvider.notifier);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('SHOP'),
        centerTitle: false,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: asyncState.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (state) {
          return Column(
            children: [
              CategoryTabs(
                categories: state.categories,
                selected: state.selected,
                onSelect: notifier.selectCategory,
              ),
              const SizedBox(height: 12),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                  itemCount: state.products.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (_, i) {
                    final p = state.products[i];
                    return ProductCard(
                      product: p,
                      onToggleWish: () => notifier.toggleWish(p.id),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
