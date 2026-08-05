import 'package:flutter/material.dart';

import '../data/users.dart';
import 'cart/cart_badge.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final user = users[0];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),

      child: Row(
        children: [
          // Drawer Button
          Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade100,

              shape: BoxShape.circle,
            ),

            child: IconButton(
              icon: const Icon(Icons.menu, size: 24),

              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            ),
          ),

          const SizedBox(width: 12),

          // User Avatar
          CircleAvatar(radius: 24, backgroundImage: NetworkImage(user.image)),

          const SizedBox(width: 12),

          // User Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  "Hello, ${user.name}",

                  maxLines: 1,

                  overflow: TextOverflow.ellipsis,

                  style: const TextStyle(
                    fontSize: 16,

                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  "Welcome Back 👋",

                  style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                ),
              ],
            ),
          ),

          // Notification
          Container(
            margin: const EdgeInsets.only(right: 8),

            decoration: BoxDecoration(
              color: Colors.grey.shade100,

              shape: BoxShape.circle,
            ),

            child: IconButton(
              icon: const Icon(Icons.notifications_outlined),

              onPressed: () {},
            ),
          ),

          // Cart
          Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade100,

              shape: BoxShape.circle,
            ),

            child: const CartBadge(),
          ),
        ],
      ),
    );
  }
}
