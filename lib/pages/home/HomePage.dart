import 'package:ecommerce_app_flutter/widgets/banner/banner_slider.dart';
import 'package:ecommerce_app_flutter/widgets/categories/category_section.dart';
import 'package:ecommerce_app_flutter/widgets/custom_app_bar.dart';
import 'package:ecommerce_app_flutter/widgets/products/popular_product_section.dart';
import 'package:ecommerce_app_flutter/widgets/search/search_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: const [
            CustomAppBar(),

            SizedBox(height: 16),

            SearchBarWidget(),

            SizedBox(height: 16),

            BannerSlider(),

            SizedBox(height: 20),

            CategorySection(),

            SizedBox(height: 20),

            PopularProductSection(),
          ],
        ),
      ),
    );
  }
}
