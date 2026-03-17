// features/auth/otp/presentation/manager/otp/cubit/otp_state.dart
part of 'otp_cubit.dart';

sealed class OtpState extends Equatable {
  const OtpState();

  @override
  List<Object> get props => [];
}

final class OtpInitial extends OtpState {}

final class OtpSuccess extends OtpState {}

final class OtpLoading extends OtpState {}

final class OtpFailure extends OtpState {
  final String errMessage;

  const OtpFailure({required this.errMessage});
}

final class ResendOtpInitial extends OtpState {}

final class ResendOtpSuccess extends OtpState {}

final class ResendOtpLoading extends OtpState {}

final class ResendOtpFailure extends OtpState {
  final String errMessage;

  const ResendOtpFailure({required this.errMessage});
}
