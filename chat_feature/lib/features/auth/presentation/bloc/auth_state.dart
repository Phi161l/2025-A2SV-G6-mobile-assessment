part of 'auth_bloc.dart';

// Base state for all authentication-related states
sealed class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object> get props => [];
}



// --------- INITIAL STATE ---------

// Initial state before any authentication action
final class AuthInitial extends AuthState {}




// --------- LOGIN STATES ---------

// Base class for all login-related states
class LoginState extends AuthState {
  const LoginState();

  @override
  List<Object> get props => [];
}

// State when login process is ongoing
class LoginLoadingState extends LoginState {
  const LoginLoadingState();

  @override
  List<Object> get props => [];
}

// State when login is successful
class LoggedinState extends LoginState {
  const LoggedinState();

  @override
  List<Object> get props => [];
}

// State when login fails
class LoginFailedState extends LoginState {
  final String message;
  const LoginFailedState(this.message);

  @override
  List<Object> get props => [message];
}

// State when user is not authenticated
class UnAuthenticatedState extends LoginState {
  const UnAuthenticatedState();

  @override
  List<Object> get props => [];
}




// --------- SIGNUP STATES ---------

// Base class for all signup-related states
class SignupState extends AuthState {
  const SignupState();

  @override
  List<Object> get props => [];
}

// State when signup process is ongoing
class SignupLoadingState extends SignupState {
  const SignupLoadingState();

  @override
  List<Object> get props => [];
}

// State when signup is successful
class SignedupState extends SignupState {
  const SignedupState();

  @override
  List<Object> get props => [];
}

// State when signup fails
class SignupFailedState extends SignupState {
  final String message;
  const SignupFailedState(this.message);

  @override
  List<Object> get props => [message];
}





// --------- LOGOUT STATES ---------

// Base class for all logout-related states
class LogoutState extends AuthState {
  const LogoutState();

  @override
  List<Object> get props => [];
}

// State when logout process is ongoing
class LogoutLoadingState extends LogoutState {
  const LogoutLoadingState();

  @override
  List<Object> get props => [];
}

// State when logout is successful
class LoggedoutState extends LogoutState {
  const LoggedoutState();

  @override
  List<Object> get props => [];
}

// State when logout fails
class LogoutFailedState extends LogoutState {
  final String message;
  const LogoutFailedState(this.message);

  @override
  List<Object> get props => [message];
}





// --------- GENERAL AUTH STATES ---------

// State when any authentication-related loading occurs
class AuthLoading extends AuthState {}

// State when the user is authenticated (general)
class AuthenticatedState extends AuthState {
  const AuthenticatedState();

  @override
  List<Object> get props => [];
}

// State for general authentication errors
class AuthError extends AuthState {
  final String message;
  const AuthError({required this.message});

  @override
  List<Object> get props => [message];
}
