import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/cart_item.dart';
import '../models/product.dart';

class CartNotifier extends Notifier<List<CartItem>> {
  @override
  List<CartItem> build() {
    return [];
  }

  void add(Product product) {
    final index = state.indexWhere((e) => e.product.id == product.id);

    if (index != -1) {
      final item = state[index];

      final newItem = item.copyWith(quantity: item.quantity + 1);

      state = [
        ...state.sublist(0, index),
        newItem,
        ...state.sublist(index + 1),
      ];
    } else {
      state = [...state, CartItem(product: product, quantity: 1)];
    }
  }

  void increase(Product product) {
    add(product);
  }

  void decrease(Product product) {
    final index = state.indexWhere((e) => e.product.id == product.id);

    if (index == -1) return;

    final item = state[index];

    if (item.quantity == 1) {
      remove(product);
      return;
    }

    final newItem = item.copyWith(quantity: item.quantity - 1);

    state = [...state.sublist(0, index), newItem, ...state.sublist(index + 1)];
  }

  void remove(Product product) {
    state = state.where((e) => e.product.id != product.id).toList();
  }

  void clear() {
    state = [];
  }

  double get totalPrice {
    return state.fold(
      0,
      (sum, item) => sum + (item.product.price * item.quantity),
    );
  }
}

final cartProvider = NotifierProvider<CartNotifier, List<CartItem>>(
  CartNotifier.new,
);
