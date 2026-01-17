import 'package:dartz/dartz.dart';
import 'package:people_voice/features/auth/data/model/user_model.dart';
import 'package:people_voice/features/auth/domain/repository/base_auth_repository.dart';

class LoginUseCase {
  final BaseAuthRepository baseAuthRepository;

  LoginUseCase(this.baseAuthRepository);

  Future<Either<String?, UserModel>> execute({
    required String phoneOrEmail,
    required String password,
  }) async {
    return await baseAuthRepository.login(
      phoneOrEmail: phoneOrEmail,
      password: password,
    );
  }
}

