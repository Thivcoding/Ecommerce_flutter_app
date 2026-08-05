import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/order.dart';

class OrderNotifier extends Notifier<List<Order>> {
  @override
  List<Order> build() {
    return [];
  }

  void createOrder(Order order) {
    state = [...state, order];
  }

  void removeOrder(String id) {
    state = state.where((order) => order.id != id).toList();
  }

  void clearOrders() {
    state = [];
  }
}

final orderProvider = NotifierProvider<OrderNotifier, List<Order>>(
  OrderNotifier.new,
);
