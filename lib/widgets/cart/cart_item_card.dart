import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/cart_item.dart';
import '../../providers/cart_provider.dart';

class CartItemCard extends ConsumerWidget {
  final CartItem item;

  const CartItemCard({super.key, required this.item});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      margin: const EdgeInsets.all(12),

      child: Padding(
        padding: const EdgeInsets.all(12),

        child: Row(
          children: [
            Image.network(
              item.product.image,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(item.product.name),

                  Text("\$${item.product.price}"),

                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          ref
                              .read(cartProvider.notifier)
                              .decrease(item.product);
                        },

                        icon: const Icon(Icons.remove_circle_outline),
                      ),

                      Text("${item.quantity}"),

                      IconButton(
                        onPressed: () {
                          ref
                              .read(cartProvider.notifier)
                              .increase(item.product);
                        },

                        icon: const Icon(Icons.add_circle_outline),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            IconButton(
              onPressed: () {
                ref.read(cartProvider.notifier).remove(item.product);
              },

              icon: const Icon(Icons.delete, color: Colors.red),
            ),
          ],
        ),
      ),
    );
  }
}
