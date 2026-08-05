import 'package:ecommerce_app_flutter/app/routes.dart';
import 'package:flutter/material.dart';

import '../../data/categories.dart';
import 'category_card.dart';

class CategorySection extends StatelessWidget {
  const CategorySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              const Text(
                "Top Categories",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const Spacer(),

              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, AppRoutes.category);
                },

                child: const Text("See All"),
              ),
            ],
          ),
        ),

        const SizedBox(height: 12),

        SizedBox(
          height: 105,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: categories.length + 1,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              if (index == 0) {
                return const CategoryCard();
              }

              return CategoryCard(category: categories[index - 1]);
            },
          ),
        ),
      ],
    );
  }
}
