import 'package:dartz/dartz.dart';
import 'package:people_voice/features/auth/data/data_source/auth_data_source.dart';
import 'package:people_voice/features/auth/data/model/user_model.dart';
import 'package:people_voice/features/auth/domain/repository/base_auth_repository.dart';

class AuthRepository implements BaseAuthRepository {
  final BaseAuthRemoteDataSource baseAuthRemoteDataSource;

  AuthRepository(this.baseAuthRemoteDataSource);

  @override
  Future<Either<String?, UserModel>> login({
    required String phoneOrEmail,
    required String password,
  }) async {
    return await baseAuthRemoteDataSource.login(
      phoneOrEmail: phoneOrEmail,
      password: password,
    );
  }

  @override
  Future<Either<String?, UserModel>> signup({
    required String email,
    required String phone,
    required String password,
    required String firstName,
    required String lastName,
  }) async {
    return await baseAuthRemoteDataSource.signup(
      email: email,
      phone: phone,
      password: password,
      firstName: firstName,
      lastName: lastName,
    );
  }

  @override
  Future<Either<String?, UserModel>> verifyOtp({
    required String otp,
  }) async {
    return await baseAuthRemoteDataSource.verifyOtp(otp: otp);
  }
}

