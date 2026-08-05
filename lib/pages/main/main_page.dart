import 'package:ecommerce_app_flutter/pages/cart/CartPage.dart';
import 'package:ecommerce_app_flutter/pages/category/CategoryPage.dart';
import 'package:ecommerce_app_flutter/pages/favorite/FavoritePage.dart';
import 'package:ecommerce_app_flutter/pages/home/HomePage.dart';
import 'package:ecommerce_app_flutter/pages/profile/ProfilePage.dart';
import 'package:ecommerce_app_flutter/widgets/app_drawer.dart';
import 'package:ecommerce_app_flutter/widgets/bottom_nav.dart';
import 'package:flutter/material.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int currentIndex = 0;

  late final List<Widget> pages;

  @override
  void initState() {
    super.initState();

    pages = [
      const HomePage(),

      const CategoryPage(),

      const FavoritePage(),

      const CartPage(),

      const ProfilePage(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(),

      body: IndexedStack(index: currentIndex, children: pages),

      bottomNavigationBar: BottomNav(
        currentIndex: currentIndex,

        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }
}
