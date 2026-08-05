import 'package:ecommerce_app_flutter/data/users.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/auth_state.dart';
// import '../models/user.dart';

class AuthNotifier extends Notifier<AuthState> {
  @override
  AuthState build() {
    return AuthState(user: users[0]);
  }

  // Login

  void login(String email, String password) {
    state = AuthState(user: users[0]);
  }

  // Logout

  void logout() {
    state = const AuthState();
  }
}

final authProvider = NotifierProvider<AuthNotifier, AuthState>(
  AuthNotifier.new,
);
