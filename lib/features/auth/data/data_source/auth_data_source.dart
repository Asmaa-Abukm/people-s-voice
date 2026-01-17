import 'package:dartz/dartz.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:people_voice/core/enums/api_method.dart';
import 'package:people_voice/core/enums/shared_preferences_keys.dart';
import 'package:people_voice/core/managers/shared_preferences/sharedPreferences_manager.dart';
import 'package:people_voice/core/resource/constants/app_constants.dart';
import 'package:people_voice/core/services/api_service.dart';
import 'package:people_voice/features/auth/data/model/user_model.dart';

import '../../../../core/notification/firebase_notification.dart';
import '../../../../generated/locale_keys.g.dart';

abstract class BaseAuthRemoteDataSource {
  Future<Either<String?, UserModel>> login({
    required String phoneOrEmail,
    required String password,
  });

  Future<Either<String?, UserModel>> signup({
    required String email,
    required String phone,
    required String password,
    required String firstName,
    required String lastName,
  });

  Future<Either<String?, UserModel>> verifyOtp({required String otp});
}

class AuthRemoteDataSource implements BaseAuthRemoteDataSource {
  @override
  Future<Either<String?, UserModel>> login({
    required String phoneOrEmail,
    required String password,
  }) async {
    String fcmToken = "";
    try {
      fcmToken = await FirebaseMessaging.instance.getToken() ?? "not_found";
      // TODO: Get actual FCM token

      print(fcmToken + '========================');
    } catch (e) {
      fcmToken = "not_found";
    }
    final result = await ApiService.instance.makeRequest(
      method: ApiMethod.post,
      endPoint: AppConstants.endPoints.login,
      body: {'email': phoneOrEmail, 'password': password},
    );

    return result.fold(
      (l) {
        if (l == 'Your account has been temporarily locked') {
          FirebaseNotifications().showNotification(
            "مرحبا",
            "   لن تستطيع الدخول بهذا الحساب الان بسبب ادخال معلومات خاطئة\nالحساب محظور لمدة ١٥ دقيقة",
          );
        }

        return Left(l);
      },

      (r) {
        try {
          final userModel = UserModel(token: '');

          // Save user data in data source
          SharedPreferencesManger.instance.setString(
            SharedPreferencesKeys.sessionId,
            r['data']['session_id'],
          );

          return Right(userModel);
        } catch (e) {
          return Left('خطأ في معالجة البيانات: ${e.toString()}');
        }
      },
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
    String fcmToken = "";
    try {
      fcmToken =
          await FirebaseMessaging.instance.getToken() ??
          "not_found"; // TODO: Get actual FCM token
    } catch (e) {
      fcmToken = "not_found";
    }
    final result = await ApiService.instance.makeRequest(
      method: ApiMethod.post,
      endPoint: AppConstants.endPoints.signup,
      body: {
        'email': email,
        'phone': phone,
        'password': password,
        'first_name': firstName,
        'last_name': lastName,
        'fcm_token': fcmToken,
      },
    );

    return result.fold((l) => Left(l), (r) {
      try {
        final userModel = UserModel.fromJson(r as Map<String, dynamic>);

        print(userModel);
        print("-----------------------");
        // Save user data in data source
        SharedPreferencesManger.instance.setString(
          SharedPreferencesKeys.token,
          userModel.token,
        );
        if (userModel.email != null) {
          SharedPreferencesManger.instance.setString(
            SharedPreferencesKeys.email,
            userModel.email!,
          );
        }
        if (userModel.phone != null) {
          SharedPreferencesManger.instance.setString(
            SharedPreferencesKeys.phoneNumber,
            userModel.phone!,
          );
        }
        if (userModel.firstName != null) {
          SharedPreferencesManger.instance.setString(
            SharedPreferencesKeys.firstName,
            userModel.firstName!,
          );
        }
        if (userModel.lastName != null) {
          SharedPreferencesManger.instance.setString(
            SharedPreferencesKeys.lastName,
            userModel.lastName!,
          );
        }
        if (userModel.userId != null) {
          SharedPreferencesManger.instance.setInt(
            SharedPreferencesKeys.userId,
            userModel.userId!,
          );
        }

        return Right(userModel);
      } catch (e) {
        return Left('خطأ في معالجة البيانات: ${e.toString()}');
      }
    });
  }

  @override
  Future<Either<String?, UserModel>> verifyOtp({required String otp}) async {
    final result = await ApiService.instance.makeRequest(
      method: ApiMethod.post,
      endPoint: AppConstants.endPoints.verifyOtp,
      body: {
        "session_id": SharedPreferencesManger.instance.getString(
          SharedPreferencesKeys.sessionId,
        ),
        "otp": otp.toString(),
      },
    );

    return result.fold((l) => Left(l), (r) {
      try {
        final userModel = UserModel.fromJson(r as Map<String, dynamic>);

        // Save user data in data source
        SharedPreferencesManger.instance.setString(
          SharedPreferencesKeys.token,
          userModel.token,
        );
        if (userModel.email != null) {
          SharedPreferencesManger.instance.setString(
            SharedPreferencesKeys.email,
            userModel.email!,
          );
        }
        if (userModel.phone != null) {
          SharedPreferencesManger.instance.setString(
            SharedPreferencesKeys.phoneNumber,
            userModel.phone!,
          );
        }
        if (userModel.firstName != null) {
          SharedPreferencesManger.instance.setString(
            SharedPreferencesKeys.firstName,
            userModel.firstName!,
          );
        }
        if (userModel.lastName != null) {
          SharedPreferencesManger.instance.setString(
            SharedPreferencesKeys.lastName,
            userModel.lastName!,
          );
        }
        if (userModel.userId != null) {
          SharedPreferencesManger.instance.setInt(
            SharedPreferencesKeys.userId,
            userModel.userId!,
          );
        }

        return Right(userModel);
      } catch (e) {
        return Left('خطأ في معالجة البيانات: ${e.toString()}');
      }
    });
  }
}
