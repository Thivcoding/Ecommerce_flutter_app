import 'package:flutter/material.dart';

import '../../data/categories.dart';
import '../../widgets/categories/category_item.dart';

class CategoryPage extends StatelessWidget {
  const CategoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Categories")),

      body: GridView.builder(
        padding: const EdgeInsets.all(16),

        itemCount: categories.length,

        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,

          crossAxisSpacing: 12,

          mainAxisSpacing: 12,

          childAspectRatio: 1.2,
        ),

        itemBuilder: (context, index) {
          return CategoryItem(category: categories[index]);
        },
      ),
    );
  }
}
