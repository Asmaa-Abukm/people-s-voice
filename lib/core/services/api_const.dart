class EndPoints {
  const EndPoints();

  /// auth
  String get login => 'auth/loginStep1';
  String get signup => 'auth/registerCitizen';
  String get logout => 'logout';
  String get verifyOtp => 'auth/verify_otp';

  /// complaint
  String get submitComplaint => 'complaints/submit';
  String get createComplaint => 'complaint/createComplaint';
  String get updateComplaintForCitizen => 'complaint/updateComplaintForCitizen';
  String get updateComplaintByEmployee => 'complaint/updateComplaintByEmployee';
  String get deleteComplaintForCitizen => 'complaint/citizen';
  String get deleteComplaintForAdmin => 'complaint/admin';
  String get complaintHistory => 'complaint/history';
}

class ApiConstants {
  const ApiConstants();
  final String baseUrlImage = '';
  // final String baseUrl = 'http://localhost:4000/api/';
  // final String baseUrl = 'http://192.168.1.104:4000/api/';
  final String baseUrl = 'http://10.37.227.104/api/';
  final int responseTimeout = 60;
  final int requestTimeout = 60;
}
