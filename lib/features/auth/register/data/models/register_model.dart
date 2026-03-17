import 'package:dio/dio.dart';

class RegisterModel {
  final String firstName;
  final String lastName;
  final String email;
  final String password;
  final String passwordConfirmation;
  final String contactPhone;
  final String gender;
  final String birthDate;
  final String job;
  final String street;
  final int cityId;
  final String? imagePath;

  const RegisterModel({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.password,
    required this.passwordConfirmation,
    required this.contactPhone,
    required this.gender,
    required this.birthDate,
    required this.job,
    required this.street,
    required this.cityId,
    this.imagePath,
  });

  FormData toFormData() {
    return FormData.fromMap({
      'first_name': firstName,
      'last_name': lastName,
      'email': email,
      'password': password,
      'password_confirmation': passwordConfirmation,
      'contact_phone': contactPhone,
      'gender': gender,
      'birth_date': birthDate,
      'job': job,
      'street': street,
      'city_id': cityId,
      if (imagePath != null)
        'image': MultipartFile.fromFileSync(
          imagePath!,
          filename: imagePath!.split('/').last,
        ),
    });
  }
}
