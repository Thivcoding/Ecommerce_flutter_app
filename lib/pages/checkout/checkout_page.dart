import 'package:ecommerce_app_flutter/models/order.dart';
import 'package:ecommerce_app_flutter/providers/order_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/cart_provider.dart';
import '../success/success_page.dart';

class CheckoutPage extends ConsumerStatefulWidget {
  const CheckoutPage({super.key});

  @override
  ConsumerState<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends ConsumerState<CheckoutPage> {
  String payment = "Cash";

  final addressController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final cart = ref.watch(cartProvider);

    final total = ref.read(cartProvider.notifier).totalPrice;

    return Scaffold(
      appBar: AppBar(title: const Text("Checkout")),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            const Text(
              "Shipping Address",

              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: addressController,

              decoration: const InputDecoration(
                border: OutlineInputBorder(),

                hintText: "Enter address",
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Payment Method",

              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            RadioListTile(
              value: "Cash",

              groupValue: payment,

              title: const Text("Cash On Delivery"),

              onChanged: (value) {
                setState(() {
                  payment = value!;
                });
              },
            ),

            RadioListTile(
              value: "ABA",

              groupValue: payment,

              title: const Text("ABA Payment"),

              onChanged: (value) {
                setState(() {
                  payment = value!;
                });
              },
            ),

            const Spacer(),

            Text(
              "Total: \$${total.toStringAsFixed(2)}",

              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,

              child: FilledButton(
                onPressed: () {
                  final order = Order(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),

                    items: cart,

                    total: total,

                    address: addressController.text,

                    payment: payment,

                    createdAt: DateTime.now(),
                  );

                  ref.read(orderProvider.notifier).createOrder(order);

                  ref.read(cartProvider.notifier).clear();

                  Navigator.pushReplacement(
                    context,

                    MaterialPageRoute(builder: (_) => const SuccessPage()),
                  );
                },

                child: const Text("Place Order"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
