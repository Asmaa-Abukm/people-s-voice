import 'package:dartz/dartz.dart';
import 'package:people_voice/features/auth/data/model/user_model.dart';

abstract class BaseAuthRepository {
  Future<Either<String?, UserModel>> login({
    required String phoneOrEmail,
    required String password,
  });

  Future<Either<String?, UserModel>> signup({
    required String phone,
    required String email,
    required String password,
    required String firstName,
    required String lastName,
  });

  Future<Either<String?, UserModel>> verifyOtp({
    required String otp,
  });
}

