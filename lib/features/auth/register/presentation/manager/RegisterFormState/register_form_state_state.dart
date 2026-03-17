part of 'register_form_state_cubit.dart';

class RegisterFormStateState extends Equatable {
  final TextEditingController firstName;
  final TextEditingController lastName;
  final TextEditingController email;
  final TextEditingController password;
  final TextEditingController passwordConfirmation;
  final TextEditingController phone;
  final TextEditingController job;
  final TextEditingController street;
  final String? gender;
  final int? cityId;
  final int? stateId;
  final String? stateName;
  final String? cityName;
  final String? image;

  const RegisterFormStateState({
    this.stateId,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.password,
    required this.passwordConfirmation,
    required this.phone,
    required this.job,
    required this.street,
    this.gender,
    this.cityId,
    this.stateName,
    this.cityName,
    this.image,
  });

  RegisterFormStateState copyWith({
    String? gender,
    int? cityId,
    String? stateName,
    String? cityName,
    String? image,
    int? stateId,
  }) {
    return RegisterFormStateState(
      firstName: firstName,
      lastName: lastName,
      email: email,
      password: password,
      passwordConfirmation: passwordConfirmation,
      phone: phone,
      job: job,
      street: street,
      gender: gender ?? this.gender,
      cityId: cityId ?? this.cityId,
      stateName: stateName ?? this.stateName,
      cityName: cityName ?? this.cityName,
      stateId: stateId ?? this.stateId,
      image: image ?? this.image,
    );
  }

  @override
  List<Object?> get props => [
    firstName,
    lastName,
    email,
    password,
    passwordConfirmation,
    phone,
    job,
    street,
    gender,
    cityId,
    stateName,
    cityName,
    stateId,
    image,
  ];
}
