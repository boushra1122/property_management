// features/auth/Editprofile&setting/presentation/manager/cubit/profile_state.dart
part of 'profile_cubit.dart';

sealed class ProfileState extends Equatable {
  const ProfileState();

  @override
  List<Object> get props => [];
}

final class ProfileInitial extends ProfileState {}

final class ProfileSuccess extends ProfileState {
  final User profileuser;

  const ProfileSuccess({required this.profileuser});

  @override
  List<Object> get props => [profileuser];
}

final class ProfileFailure extends ProfileState {
  final String errMessage;

  const ProfileFailure({required this.errMessage});

  @override
  List<Object> get props => [errMessage];
}

final class ProfileLoading extends ProfileState {}

final class EditProfileSuccess extends ProfileState {}

final class EditProfileFailure extends ProfileState {
  final String errMessage;

  const EditProfileFailure({required this.errMessage});
}

final class EditProfileLoading extends ProfileState {}
