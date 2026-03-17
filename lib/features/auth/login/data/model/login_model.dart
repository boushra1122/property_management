import 'package:dio/dio.dart';

class LoginModel {
  final String email;
  final String password;
  final bool? rememberMe;
  final String? fcmToken;

  const LoginModel({
    this.rememberMe,
    this.fcmToken,
    required this.email,
    required this.password,
  });

  FormData toFormData() {
    return FormData.fromMap({
      'email': email,
      'password': password,
      'remember_me': rememberMe,
      'fcm_token': fcmToken,
    });
  }
}
