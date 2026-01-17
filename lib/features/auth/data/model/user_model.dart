import 'package:equatable/equatable.dart';

class UserModel extends Equatable {
  final String token;
  final String? email;
  final String? phone;
  final String? firstName;
  final String? lastName;
  final int? userId;

  const UserModel({
    required this.token,
    this.email,
    this.phone,
    this.firstName,
    this.lastName,
    this.userId,
  });


  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      token: json['data']['token'] as String? ?? '',
      email: json['data']['user']['email'] as String?,
      phone: json['data']['user']['phone'].toString() as String?,
      firstName: json['data']['user']['first_name'] as String?,
      lastName: json['data']['user']['last_name'] as String?,
      userId: json['data']['user']['id'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'email': email,
      'phone': phone,
      'first_name': firstName,
      'last_name': lastName,
      'id': userId,
    };
  }

  @override
  List<Object?> get props => [token, email, phone, firstName, lastName, userId];
}

