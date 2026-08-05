import 'package:flutter/material.dart';

class BottomNav extends StatelessWidget {
  final int currentIndex;

  final Function(int) onTap;

  const BottomNav({super.key, required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: currentIndex,

      onDestinationSelected: onTap,

      destinations: const [
        NavigationDestination(icon: Icon(Icons.home), label: "Home"),

        NavigationDestination(icon: Icon(Icons.category), label: "Category"),

        NavigationDestination(icon: Icon(Icons.favorite), label: "Favorite"),

        NavigationDestination(icon: Icon(Icons.shopping_cart), label: "Cart"),

        NavigationDestination(icon: Icon(Icons.person), label: "Profile"),
      ],
    );
  }
}
