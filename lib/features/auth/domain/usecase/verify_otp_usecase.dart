import 'package:dartz/dartz.dart';
import 'package:people_voice/features/auth/data/model/user_model.dart';
import 'package:people_voice/features/auth/domain/repository/base_auth_repository.dart';

class VerifyOtpUseCase {
  final BaseAuthRepository baseAuthRepository;

  VerifyOtpUseCase(this.baseAuthRepository);

  Future<Either<String?, UserModel>> execute({
    required String otp,
  }) async {
    return await baseAuthRepository.verifyOtp(otp: otp);
  }
}

