import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../models/user.dart';

abstract class RemoteDataSource {
  Future<Either<Failure, String>> login(String email, String password);

  Future<Either<Failure, void>> register(
    String name,
    String email,
    String password,
  );

  Future<Either<Failure, UserModel>> getMe(String token);
}
