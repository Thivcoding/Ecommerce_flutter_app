import 'package:flutter/material.dart';

import '../../models/order.dart';

class OrderDetailPage extends StatelessWidget {
  final Order order;

  const OrderDetailPage({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Order #${order.id}")),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // Order Information
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      "Order Information",

                      style: Theme.of(context).textTheme.titleLarge,
                    ),

                    const SizedBox(height: 10),

                    Text("Order ID: ${order.id}"),

                    Text("Date: ${order.createdAt}"),

                    Text("Payment: ${order.payment}"),

                    Text("Address: ${order.address}"),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            Text("Products", style: Theme.of(context).textTheme.titleLarge),

            const SizedBox(height: 10),

            ListView.builder(
              shrinkWrap: true,

              physics: const NeverScrollableScrollPhysics(),

              itemCount: order.items.length,

              itemBuilder: (context, index) {
                final item = order.items[index];

                return Card(
                  child: ListTile(
                    leading: Image.network(
                      item.product.image,

                      width: 60,

                      height: 60,

                      fit: BoxFit.cover,
                    ),

                    title: Text(item.product.name),

                    subtitle: Text("Qty: ${item.quantity}"),

                    trailing: Text(
                      "\$${item.product.price * item.quantity}",

                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 20),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    const Text(
                      "Total",

                      style: TextStyle(
                        fontSize: 20,

                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      "\$${order.total}",

                      style: const TextStyle(
                        fontSize: 20,

                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
