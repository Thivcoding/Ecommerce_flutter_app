import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/category.dart';
import '../../providers/product_provider.dart';

class CategoryCard extends ConsumerWidget {
  final Category? category;

  const CategoryCard({super.key, this.category});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(productProvider);

    final selected = state.categoryId == category?.id;

    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () {
        ref.read(productProvider.notifier).selectCategory(category?.id);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        width: 85,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: selected
              ? Theme.of(context).colorScheme.primaryContainer
              : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected
                ? Theme.of(context).colorScheme.primary
                : Colors.transparent,
            width: 2,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 25,
              backgroundColor: Colors.white,
              backgroundImage: category == null
                  ? null
                  : NetworkImage(category!.image),
              child: category == null ? const Icon(Icons.apps) : null,
            ),

            const SizedBox(height: 8),

            Text(
              category?.name ?? "All",
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: selected
                    ? Theme.of(context).colorScheme.primary
                    : Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
