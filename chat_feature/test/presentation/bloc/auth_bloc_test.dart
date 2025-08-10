import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:auth_chat_feature/features/auth/domain/usecases/check_authenticated_usecase.dart';
import 'package:auth_chat_feature/features/auth/domain/usecases/login_usecase.dart';
import 'package:auth_chat_feature/features/auth/domain/usecases/logout_usecase.dart';
import 'package:auth_chat_feature/features/auth/domain/usecases/signup_usecase.dart';
import 'package:auth_chat_feature/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:auth_chat_feature/core/error/failure.dart';

// Mock classes for each UseCase
class MockSignupUseCase extends Mock implements SignupUseCase {}
class MockLoginUseCase extends Mock implements LoginUseCase {}
class MockLogoutUseCase extends Mock implements LogoutUseCase {}
class MockCheckAuthenticatedUseCase extends Mock implements CheckAuthenticatedUseCase {}

void main() {
  late AuthBloc authBloc;
  late MockSignupUseCase mockSignupUseCase;
  late MockLoginUseCase mockLoginUseCase;
  late MockLogoutUseCase mockLogoutUseCase;
  late MockCheckAuthenticatedUseCase mockCheckAuthUseCase;

  setUp(() {
    mockSignupUseCase = MockSignupUseCase();
    mockLoginUseCase = MockLoginUseCase();
    mockLogoutUseCase = MockLogoutUseCase();
    mockCheckAuthUseCase = MockCheckAuthenticatedUseCase();

    authBloc = AuthBloc(
      signupUseCase: mockSignupUseCase,
      loginUseCase: mockLoginUseCase,
      logoutUseCase: mockLogoutUseCase,
      checkAuthenticatedUseCase: mockCheckAuthUseCase,
    );
  });

  group('AuthBloc Tests', () {
    test('initial state is AuthInitial', () {
      expect(authBloc.state, equals(AuthInitial()));
    });

    blocTest<AuthBloc, AuthState>(
      'emits [AuthInitial, AuthenticatedState] when CheckAuthenticatedEvent returns true',
      build: () {
        when(() => mockCheckAuthUseCase.call()).thenAnswer((_) async => true);
        return authBloc;
      },
      act: (bloc) => bloc.add(CheckAuthenticatedEvent()),
      expect: () => [AuthInitial(), const AuthenticatedState()],
    );

    blocTest<AuthBloc, AuthState>(
      'emits [AuthInitial, UnAuthenticatedState] when CheckAuthenticatedEvent returns false',
      build: () {
        when(() => mockCheckAuthUseCase.call()).thenAnswer((_) async => false);
        return authBloc;
      },
      act: (bloc) => bloc.add(CheckAuthenticatedEvent()),
      expect: () => [AuthInitial(), const UnAuthenticatedState()],
    );

    blocTest<AuthBloc, AuthState>(
      'emits [LoginLoadingState, LoggedinState] on successful LoginEvent',
      build: () {
        when(() => mockLoginUseCase.call('email', 'pass'))
            .thenAnswer((_) async => const Right(null));
        return authBloc;
      },
      act: (bloc) => bloc.add(const LoginEvent(email: 'email', password: 'pass')),
      expect: () => [const LoginLoadingState(), const LoggedinState()],
    );

    blocTest<AuthBloc, AuthState>(
      'emits [LoginLoadingState, LoginFailedState] on failed LoginEvent',
      build: () {
        when(() => mockLoginUseCase.call('email', 'pass'))
            .thenAnswer((_) async => Left(ServerFailure('Login failed')));
        return authBloc;
      },
      act: (bloc) => bloc.add(const LoginEvent(email: 'email', password: 'pass')),
      expect: () => [const LoginLoadingState(), LoginFailedState('Login failed')],
    );

    blocTest<AuthBloc, AuthState>(
      'emits [SignupLoadingState, SignedupState] on successful SignupEvent',
      build: () {
        when(() => mockSignupUseCase.call('name', 'email', 'pass'))
            .thenAnswer((_) async => const Right(null));
        return authBloc;
      },
      act: (bloc) =>
          bloc.add(const SignupEvent(name: 'name', email: 'email', password: 'pass')),
      expect: () => [const SignupLoadingState(), const SignedupState()],
    );

    blocTest<AuthBloc, AuthState>(
      'emits [SignupLoadingState, SignupFailedState] on failed SignupEvent',
      build: () {
        when(() => mockSignupUseCase.call('name', 'email', 'pass'))
            .thenAnswer((_) async => Left(ServerFailure('Signup failed')));
        return authBloc;
      },
      act: (bloc) =>
          bloc.add(const SignupEvent(name: 'name', email: 'email', password: 'pass')),
      expect: () => [const SignupLoadingState(), SignupFailedState('Signup failed')],
    );

    blocTest<AuthBloc, AuthState>(
      'emits [LogoutLoadingState, LoggedoutState] on successful LogoutEvent',
      build: () {
        when(() => mockLogoutUseCase.call()).thenAnswer((_) async => null);
        return authBloc;
      },
      act: (bloc) => bloc.add(LogoutEvent()),
      expect: () => [const LogoutLoadingState(), const LoggedoutState()],
    );

    blocTest<AuthBloc, AuthState>(
      'emits [LogoutLoadingState, LogoutFailedState] on failed LogoutEvent',
      build: () {
        when(() => mockLogoutUseCase.call())
            .thenThrow(ServerFailure('Logout failed'));
        return authBloc;
      },
      act: (bloc) => bloc.add(LogoutEvent()),
      expect: () => [const LogoutLoadingState(), LogoutFailedState('Logout failed')],
    );
  });
}
