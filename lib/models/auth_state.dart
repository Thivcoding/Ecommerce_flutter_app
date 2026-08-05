import 'user.dart';

class AuthState {
  final User? user;

  final bool isLoading;

  const AuthState({this.user, this.isLoading = false});

  bool get isLoggedIn {
    return user != null;
  }

  AuthState copyWith({User? user, bool? isLoading}) {
    return AuthState(
      user: user ?? this.user,

      isLoading: isLoading ?? this.isLoading,
    );
  }
}
