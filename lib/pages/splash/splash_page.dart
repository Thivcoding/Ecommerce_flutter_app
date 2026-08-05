import 'dart:async';

import 'package:ecommerce_app_flutter/app/routes.dart';
import 'package:ecommerce_app_flutter/providers/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SplashPage extends ConsumerStatefulWidget {
  const SplashPage({super.key});

  @override
  ConsumerState<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends ConsumerState<SplashPage>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;

  late AnimationController _scaleController;

  late Animation<double> _fadeAnimation;

  late Animation<double> _scaleAnimation;

  Timer? _timer;

  @override
  void initState() {
    super.initState();

    //
    // Fade Animation
    //

    _fadeController = AnimationController(
      vsync: this,

      duration: const Duration(seconds: 2),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,

      curve: Curves.easeIn,
    );

    //
    // Scale Animation
    //

    _scaleController = AnimationController(
      vsync: this,

      duration: const Duration(seconds: 2),
    );

    _scaleAnimation = Tween<double>(begin: 0.5, end: 1).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.elasticOut),
    );

    _fadeController.forward();

    _scaleController.forward();

    // Check Login After Animation

    _startNavigation();
  }

  void _startNavigation() {
    _timer = Timer(const Duration(seconds: 3), () {
      if (!mounted) return;

      final auth = ref.read(authProvider);

      if (auth.isLoggedIn) {
        Navigator.pushReplacementNamed(context, AppRoutes.main);
      } else {
        Navigator.pushReplacementNamed(context, AppRoutes.login);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();

    _fadeController.dispose();

    _scaleController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,

        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,

            end: Alignment.bottomCenter,

            colors: [
              Theme.of(context).colorScheme.primary,

              Theme.of(context).colorScheme.primaryContainer,
            ],
          ),
        ),

        child: Center(
          child: FadeTransition(
            opacity: _fadeAnimation,

            child: ScaleTransition(
              scale: _scaleAnimation,

              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  //
                  // App Logo
                  //
                  Container(
                    width: 120,

                    height: 120,

                    decoration: BoxDecoration(
                      color: Colors.white,

                      borderRadius: BorderRadius.circular(30),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,

                          blurRadius: 15,

                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),

                    child: Icon(
                      Icons.shopping_cart_rounded,

                      size: 70,

                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),

                  const SizedBox(height: 30),

                  //
                  // App Name
                  //
                  Text(
                    "E-Commerce",

                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Colors.white,

                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "Shop anytime, anywhere",

                    style: Theme.of(
                      context,
                    ).textTheme.bodyLarge?.copyWith(color: Colors.white70),
                  ),

                  const SizedBox(height: 40),

                  const CircularProgressIndicator(color: Colors.white),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
