import 'package:ecommerce_app_flutter/providers/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/routes.dart';
import '../../providers/auth_provider.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authProvider);

    final user = auth.user;

    if (user == null) {
      return Center(
        child: FilledButton(
          onPressed: () {
            Navigator.pushReplacementNamed(context, AppRoutes.login);
          },

          child: const Text("Login"),
        ),
      );
    }

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profile Header
            Container(
              width: double.infinity,

              padding: const EdgeInsets.only(top: 50, bottom: 30),

              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue, Colors.blue.shade300],
                ),

                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(30),

                  bottomRight: Radius.circular(30),
                ),
              ),

              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,

                    backgroundColor: Colors.white,

                    child: CircleAvatar(
                      radius: 46,

                      backgroundImage: NetworkImage(user.image),
                    ),
                  ),

                  const SizedBox(height: 15),

                  Text(
                    user.name,

                    style: const TextStyle(
                      color: Colors.white,

                      fontSize: 24,

                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    user.email,

                    style: const TextStyle(color: Colors.white70, fontSize: 15),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Menu List
            _profileItem(
              icon: Icons.shopping_bag_outlined,

              title: "My Orders",

              subtitle: "View your orders",

              onTap: () {
                Navigator.pushNamed(context, AppRoutes.order);
              },
            ),

            _profileItem(
              icon: Icons.location_on_outlined,

              title: "My Address",

              subtitle: user.address,

              onTap: () {},
            ),

            _profileItem(
              icon: Icons.settings_outlined,

              title: "Settings",

              subtitle: "App settings",

              onTap: () {},
            ),

            Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              elevation: 2,
              child: Consumer(
                builder: (context, ref, child) {
                  final themeMode = ref.watch(themeProvider);

                  return SwitchListTile(
                    secondary: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade50,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        themeMode == ThemeMode.dark
                            ? Icons.dark_mode
                            : Icons.light_mode,
                        color: Colors.blue,
                      ),
                    ),
                    title: const Text(
                      "Dark Mode",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      themeMode == ThemeMode.dark
                          ? "Dark theme enabled"
                          : "Light theme enabled",
                    ),
                    value: themeMode == ThemeMode.dark,
                    onChanged: (value) {
                      if (value) {
                        ref.read(themeProvider.notifier).setDarkMode();
                      } else {
                        ref.read(themeProvider.notifier).setLightMode();
                      }
                    },
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            // Logout Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),

              child: SizedBox(
                width: double.infinity,

                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.red,

                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),

                  onPressed: () {
                    ref.read(authProvider.notifier).logout();

                    Navigator.pushReplacementNamed(context, AppRoutes.login);
                  },

                  icon: const Icon(Icons.logout),

                  label: const Text("Logout"),
                ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _profileItem({
    required IconData icon,

    required String title,

    required String subtitle,

    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),

      elevation: 2,

      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(10),

          decoration: BoxDecoration(
            color: Colors.blue.shade50,

            shape: BoxShape.circle,
          ),

          child: Icon(icon, color: Colors.blue),
        ),

        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),

        subtitle: Text(subtitle),

        trailing: const Icon(Icons.arrow_forward_ios, size: 16),

        onTap: onTap,
      ),
    );
  }
}
