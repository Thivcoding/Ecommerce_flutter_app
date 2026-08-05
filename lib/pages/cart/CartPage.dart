import 'package:ecommerce_app_flutter/app/routes.dart';
import 'package:ecommerce_app_flutter/widgets/cart/cart_item_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/cart_provider.dart';

class CartPage extends ConsumerWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartProvider);

    final total = ref.read(cartProvider.notifier).totalPrice;

    if (cart.isEmpty) {
      return const Scaffold(body: Center(child: Text("Cart is Empty")));
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Shopping Cart")),

      body: ListView.builder(
        itemCount: cart.length,

        itemBuilder: (context, index) {
          return CartItemCard(item: cart[index]);
        },
      ),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          mainAxisSize: MainAxisSize.min,

          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                const Text("Total"),

                Text("\$${total.toStringAsFixed(2)}"),
              ],
            ),

            const SizedBox(height: 16),

            SizedBox(
              width: double.infinity,

              child: FilledButton(
                onPressed: () {
                  Navigator.pushNamed(context, AppRoutes.checkout);
                },

                child: const Text("Checkout"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
