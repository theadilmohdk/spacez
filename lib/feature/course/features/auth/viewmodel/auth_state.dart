abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class Authenticated extends AuthState {}

class AuthRefresh extends AuthState {}

class AuthFirstTime extends AuthState {}

class UnAuthenticated extends AuthState {}

class AuthError extends AuthState {
  final String error;

  AuthError(this.error);
}

extension AuthStateHelper on AuthState {
  bool get isLoading => this is AuthLoading;

  bool get isAuthenticated => this is Authenticated;
}
