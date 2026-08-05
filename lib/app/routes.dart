import 'package:ecommerce_app_flutter/pages/cart/CartPage.dart';
import 'package:ecommerce_app_flutter/pages/category/CategoryPage.dart';
import 'package:ecommerce_app_flutter/pages/checkout/checkout_page.dart';
import 'package:ecommerce_app_flutter/pages/orders/orders_page.dart';
import 'package:ecommerce_app_flutter/pages/products/product_list_page.dart';
import 'package:ecommerce_app_flutter/pages/success/success_page.dart';
import 'package:flutter/material.dart';

import '../models/product.dart';
import '../pages/auth/login_page.dart';
import '../pages/detail/detail_page.dart';
import '../pages/main/main_page.dart';
import '../pages/splash/splash_page.dart';

class AppRoutes {
  static const splash = '/';
  static const login = '/login';

  static const main = '/main';

  static const category = '/category';
  static const products = '/products';
  static const detail = '/detail';
  static const cart = '/cart';
  static const checkout = "/checkout";
  static const success = "/success";
  static const order = "/order";

  static final routes = <String, WidgetBuilder>{
    splash: (context) => const SplashPage(),
    login: (context) => const LoginPage(),

    main: (context) => const MainPage(),

    category: (context) => const CategoryPage(),

    products: (context) => const ProductListPage(),

    cart: (context) => const CartPage(),
    checkout: (context) => const CheckoutPage(),

    order: (context) => const OrdersPage(),

    success: (context) => const SuccessPage(),
  };

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case detail:
        final product = settings.arguments as Product;

        return MaterialPageRoute(builder: (_) => DetailPage(product: product));

      default:
        return MaterialPageRoute(builder: (_) => const SplashPage());
    }
  }
}
