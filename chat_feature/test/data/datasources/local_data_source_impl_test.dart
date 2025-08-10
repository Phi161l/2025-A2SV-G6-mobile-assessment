import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:auth_chat_feature/features/auth/data/datasources/local_data_source_impl.dart';

class MockFlutterSecureStorage extends Mock implements FlutterSecureStorage {}

void main() {
  late LocalDataSourceImpl localDataSource;
  late MockFlutterSecureStorage mockStorage;

  setUp(() {
    mockStorage = MockFlutterSecureStorage();
    localDataSource = LocalDataSourceImpl(storage: mockStorage);
  });

  group('saveToken', () {
    test('calls storage.write with correct key and token', () async {
      const token = 'test_token';

      when(() => mockStorage.write(key: any(named: 'key'), value: any(named: 'value')))
          .thenAnswer((_) async {});

      await localDataSource.saveToken(token);

      verify(() => mockStorage.write(key: 'access_token', value: token)).called(1);
    });
  });

  group('getToken', () {
    test('calls storage.read and returns token', () async {
      const token = 'stored_token';

      when(() => mockStorage.read(key: any(named: 'key')))
          .thenAnswer((_) async => token);

      final result = await localDataSource.getToken();

      expect(result, token);
      verify(() => mockStorage.read(key: 'access_token')).called(1);
    });
  });

  group('deleteToken', () {
    test('calls storage.delete with correct key', () async {
      when(() => mockStorage.delete(key: any(named: 'key')))
          .thenAnswer((_) async {});

      await localDataSource.deleteToken();

      verify(() => mockStorage.delete(key: 'access_token')).called(1);
    });
  });
}
