import 'dart:math';

import 'package:dartz/dartz.dart';
import 'package:people_voice/features/auth/data/model/user_model.dart';
import 'package:people_voice/features/auth/domain/repository/base_auth_repository.dart';

class SignupUseCase {
  final BaseAuthRepository baseAuthRepository;

  SignupUseCase(this.baseAuthRepository);

  Future<Either<String?, UserModel>> execute({
    required String phone,
    required String email,
    required String password,
    required String firstName,
    required String lastName,
  }) async {
    return await baseAuthRepository.signup(
      phone: phone,
      email: email,
      password: password,
      firstName: firstName,
      lastName: lastName,
    );
  }
}

