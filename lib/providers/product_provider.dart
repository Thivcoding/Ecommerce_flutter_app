import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/products.dart';
import '../models/product.dart';

class ProductState {
  final List<Product> products;

  final int? categoryId;

  final String keyword;

  const ProductState({
    required this.products,

    this.categoryId,

    this.keyword = "",
  });

  ProductState copyWith({
    List<Product>? products,

    int? categoryId,

    String? keyword,
  }) {
    return ProductState(
      products: products ?? this.products,

      categoryId: categoryId,

      keyword: keyword ?? this.keyword,
    );
  }
}

class ProductNotifier extends Notifier<ProductState> {
  @override
  ProductState build() {
    // IMPORTANT
    // Keep ALL Products

    return ProductState(products: products);
  }

  void selectCategory(int? id) {
    state = state.copyWith(categoryId: id);
  }

  void search(String keyword) {
    state = state.copyWith(keyword: keyword);
  }

  List<Product> get filteredProducts {
    List<Product> result = state.products;

    // Category Filter

    if (state.categoryId != null) {
      result = result.where((product) {
        return product.category.id == state.categoryId;
      }).toList();
    }

    // Search Filter

    if (state.keyword.isNotEmpty) {
      result = result.where((product) {
        return product.name.toLowerCase().contains(state.keyword.toLowerCase());
      }).toList();
    }

    return result;
  }
}

final filteredProductsProvider = Provider<List<Product>>((ref) {
  final state = ref.watch(productProvider);

  List<Product> products = state.products;

  // Category Filter
  if (state.categoryId != null) {
    products = products.where((product) {
      return product.category.id == state.categoryId;
    }).toList();
  }

  // Search Filter
  if (state.keyword.isNotEmpty) {
    products = products.where((product) {
      return product.name.toLowerCase().contains(state.keyword.toLowerCase());
    }).toList();
  }

  return products;
});

final productProvider = NotifierProvider<ProductNotifier, ProductState>(
  ProductNotifier.new,
);
