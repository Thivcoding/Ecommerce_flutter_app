import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/category.dart';
import '../../providers/product_provider.dart';
import '../../app/routes.dart';

class CategoryItem extends ConsumerWidget {
  final Category category;

  const CategoryItem({super.key, required this.category});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: () {
        // Save Selected Category

        ref.read(productProvider.notifier).selectCategory(category.id);

        // Go Product Page

        Navigator.pushNamed(context, AppRoutes.products);
      },

      child: Container(
        decoration: BoxDecoration(
          color: Colors.blue.shade50,

          borderRadius: BorderRadius.circular(20),
        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            CircleAvatar(
              radius: 30,

              backgroundImage: NetworkImage(category.image),
            ),

            const SizedBox(height: 8),

            Text(
              category.name,

              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
