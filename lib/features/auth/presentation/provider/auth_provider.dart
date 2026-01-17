import 'package:flutter/material.dart';
import 'package:people_voice/core/error/error_model.dart';
import 'package:people_voice/core/enums/controller_status.dart';
import 'package:people_voice/core/managers/locator/manager_locator.dart';
import 'package:people_voice/features/auth/data/model/user_model.dart';
import 'package:people_voice/features/auth/domain/usecase/login_usecase.dart';
import 'package:people_voice/features/auth/domain/usecase/signup_usecase.dart';
import 'package:people_voice/features/auth/domain/usecase/verify_otp_usecase.dart';

class AuthProvider with ChangeNotifier {
  ControllerStatus loginStatus = ControllerStatus.initial;
  ControllerStatus signupStatus = ControllerStatus.initial;
  ControllerStatus verifyOtpStatus = ControllerStatus.initial;

  final LoginUseCase loginUseCase = LoginUseCase(sl());
  final SignupUseCase signupUseCase = SignupUseCase(sl());
  final VerifyOtpUseCase verifyOtpUseCase = VerifyOtpUseCase(sl());

  ErrorModel? loginError;
  ErrorModel? signupError;
  ErrorModel? verifyOtpError;

  UserModel? loggedInUser;
  UserModel? signedUpUser;
  UserModel? verifiedUser;

  Future<void> login({
    required String phoneOrEmail,
    required String password,
  }) async {
    loginStatus = ControllerStatus.loading;
    notifyListeners();

    final result = await loginUseCase.execute(
      phoneOrEmail: phoneOrEmail,
      password: password,
    );

    return result.fold(
      (l) {
        loginStatus = ControllerStatus.error;
        loginError = ErrorModel(message: l ?? 'حدث خطأ غير معروف');
        notifyListeners();
      },
      (r) {
        loginStatus = ControllerStatus.loaded;
        loggedInUser = r;
        notifyListeners();
      },
    );
  }

  Future<void> signup({
    required String phone,
    required String email,
    required String password,
    required String firstName,
    required String lastName,
  }) async {
    signupStatus = ControllerStatus.loading;
    notifyListeners();

    final result = await signupUseCase.execute(
      phone: phone,
      email: email,
      password: password,
      firstName: firstName,
      lastName: lastName,
    );

    return result.fold(
      (l) {
        signupStatus = ControllerStatus.error;
        signupError = ErrorModel(message: l ?? 'حدث خطأ غير معروف');
        notifyListeners();
      },
      (r) {
        signupStatus = ControllerStatus.loaded;
        signedUpUser = r;
        notifyListeners();
      },
    );
  }

  Future<void> verifyOtp({
    required String otp,
  }) async {
    verifyOtpStatus = ControllerStatus.loading;
    notifyListeners();

    final result = await verifyOtpUseCase.execute(otp: otp);

    return result.fold(
      (l) {
        verifyOtpStatus = ControllerStatus.error;
        verifyOtpError = ErrorModel(message: l ?? 'حدث خطأ غير معروف');
        notifyListeners();
      },
      (r) {
        verifyOtpStatus = ControllerStatus.loaded;
        verifiedUser = r;
        notifyListeners();
      },
    );
  }
}
