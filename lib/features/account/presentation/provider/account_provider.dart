import 'package:flutter/material.dart';
import 'package:people_voice/core/error/error_model.dart';
import 'package:people_voice/core/enums/controller_status.dart';
import 'package:people_voice/core/managers/locator/manager_locator.dart';
import 'package:people_voice/features/account/domain/usecase/logout_usecase.dart';

class AccountProvider with ChangeNotifier {
  ControllerStatus logoutStatus = ControllerStatus.initial;

  final LogoutUseCase logoutUseCase = LogoutUseCase(sl());

  ErrorModel? logoutError;

  Future<void> logout() async {
    logoutStatus = ControllerStatus.loading;
    notifyListeners();

    try {
      await logoutUseCase.execute();
      logoutStatus = ControllerStatus.loaded;
      notifyListeners();
    } catch (e) {
      logoutStatus = ControllerStatus.error;
      logoutError = ErrorModel(
        message: 'حدث خطأ أثناء تسجيل الخروج: ${e.toString()}',
      );
      notifyListeners();
    }
  }
}
