import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mocktail/mocktail.dart';

import 'package:auth_chat_feature/features/auth/data/datasources/remote_data_source_impl.dart';
import 'package:auth_chat_feature/core/error/failure.dart';

// Create a mock class for http.Client using mocktail
class MockHttpClient extends Mock implements http.Client {}

// Fake class for Uri to register fallback value for mocktail
class FakeUri extends Fake implements Uri {}

void main() {
  // Register fallback for Uri before all tests
  setUpAll(() {
    registerFallbackValue(FakeUri());
  });

  late RemoteDataSourceImpl remoteDataSource;
  late MockHttpClient mockHttpClient;

  setUp(() {
    mockHttpClient = MockHttpClient();
    remoteDataSource = RemoteDataSourceImpl(client: mockHttpClient);
  });

  group('login', () {
    final tEmail = 'test@example.com';
    final tPassword = 'password123';
    final tToken = 'token123';

    test('returns token on 201 response', () async {
      // arrange
      when(() => mockHttpClient.post(
        Uri.parse('https://g5-flutter-learning-path-be-tvum.onrender.com/api/v3/auth/login'),
        headers: any(named: 'headers'),
        body: any(named: 'body'),
      )).thenAnswer(
        (_) async => http.Response(
          jsonEncode({'data': {'access_token': tToken}}),
          201,
        ),
      );

      // act
      final result = await remoteDataSource.login(tEmail, tPassword);

      // assert
      expect(result, Right(tToken));
      verify(() => mockHttpClient.post(
        Uri.parse('https://g5-flutter-learning-path-be-tvum.onrender.com/api/v3/auth/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': tEmail, 'password': tPassword}),
      )).called(1);
    });

    test('returns UnauthorizedFailure on 401 response', () async {
      // arrange
      when(() => mockHttpClient.post(
        any(),
        headers: any(named: 'headers'),
        body: any(named: 'body'),
      )).thenAnswer((_) async => http.Response('Unauthorized', 401));

      // act
      final result = await remoteDataSource.login(tEmail, tPassword);

      // assert
      expect(result, Left(const UnauthorizedFailure('Invalid email or password')));
    });

    test('returns ServerFailure on other errors', () async {
      // arrange
      when(() => mockHttpClient.post(
        any(),
        headers: any(named: 'headers'),
        body: any(named: 'body'),
      )).thenAnswer((_) async => http.Response(
          jsonEncode({'message': 'Error occurred'}),
          500,
        ));

      // act
      final result = await remoteDataSource.login(tEmail, tPassword);

      // assert
      expect(result, Left(ServerFailure('Login failed, please try again. Error occurred')));
    });
  });
}
