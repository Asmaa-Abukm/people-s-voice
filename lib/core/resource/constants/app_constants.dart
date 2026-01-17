import 'dart:io';

import '../../services/api_const.dart';




class AppConstants {
  static const String appVersion = "2.0.0";
  static bool isIos = Platform.isIOS;
  static bool isDevMode = false;

  static const EndPoints endPoints = EndPoints();
  static const ApiConstants apiConstants = ApiConstants();
}
