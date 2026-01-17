import 'package:people_voice/features/account/domain/repository/base_account_repository.dart';

class LogoutUseCase {
  final BaseAccountRepository baseAccountRepository;

  LogoutUseCase(this.baseAccountRepository);

  Future<void> execute() async {
    return await baseAccountRepository.logout();
  }
}

