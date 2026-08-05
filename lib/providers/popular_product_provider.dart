import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/product.dart';
import 'product_provider.dart';

final popularProductProvider = Provider<List<Product>>((ref) {
  final products = ref.watch(productProvider).products;

  return products.where((product) => product.rating >= 4.8).take(6).toList();
});
