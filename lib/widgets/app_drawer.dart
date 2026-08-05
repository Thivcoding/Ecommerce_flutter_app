import 'package:ecommerce_app_flutter/app/routes.dart';
import 'package:ecommerce_app_flutter/data/users.dart';
import 'package:ecommerce_app_flutter/pages/orders/orders_page.dart';
import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final user = users[0];

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,

        children: [
          UserAccountsDrawerHeader(
            accountName: Text(user.name),

            accountEmail: Text(user.email),

            currentAccountPicture: CircleAvatar(
              backgroundImage: NetworkImage(user.image),
            ),
          ),

          ListTile(
            leading: const Icon(Icons.home),

            title: const Text("Home"),

            onTap: () {
              Navigator.pop(context);
            },
          ),

          ListTile(
            leading: const Icon(Icons.receipt_long),

            title: const Text("My Orders"),

            onTap: () {
              Navigator.push(
                context,

                MaterialPageRoute(builder: (_) => const OrdersPage()),
              );
            },
          ),

          ListTile(
            leading: const Icon(Icons.settings),

            title: const Text("Settings"),
          ),

          ListTile(
            leading: const Icon(Icons.logout),

            title: const Text("Logout"),

            onTap: () {
              Navigator.pushReplacementNamed(context, AppRoutes.login);
            },
          ),
        ],
      ),
    );
  }
}
