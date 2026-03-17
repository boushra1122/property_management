// features/auth/Editprofile&setting/presentation/manager/cubit/profile_cubit.dart
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:property_management/core1/api/api_consumer.dart';
import 'package:property_management/core1/api/end_points.dart';
import 'package:property_management/core1/errors/exception.dart';
import 'package:property_management/features/auth/Editprofile&setting/data/model/profilemodel.dart';
import 'package:dio/dio.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final ApiConsumer api;
  User? profileuser;
  XFile? profilepic;
  String? userimage;

  String selectedBirthYear = '';
  String selectedGender = '';
  String selectedCity = '';
  String cityid = '';

  late TextEditingController firstNameController;
  late TextEditingController lastNameController;
  late TextEditingController jobController;
  late TextEditingController phoneController;
  late TextEditingController streetController;

  ProfileCubit(this.api) : super(ProfileInitial()) {
    firstNameController = TextEditingController();
    lastNameController = TextEditingController();
    jobController = TextEditingController();
    phoneController = TextEditingController();
    streetController = TextEditingController();
  }

  @override
  Future<void> close() {
    firstNameController.dispose();
    lastNameController.dispose();
    jobController.dispose();
    phoneController.dispose();
    streetController.dispose();
    return super.close();
  }

  Future<void> profileshow() async {
    emit(ProfileLoading());
    try {
      final response = await api.get(
        EndPoints.showprofile,
        requiresToken: true,
        requiresLocale: true,
      );

      final profileModel = ProfileModel.fromJson(response);
      profileuser = profileModel.data?.user;
       userimage=profileuser!.image;

      if (profileuser != null) {
        firstNameController.text = profileuser!.firstName ?? '';
        lastNameController.text = profileuser!.lastName ?? '';
        jobController.text = profileuser!.job ?? '';
        phoneController.text = profileuser!.contactPhone ?? '';
        streetController.text = profileuser!.street ?? '';
        selectedBirthYear = profileuser!.birthDate ?? "";
        selectedGender = profileuser!.gender ?? "";
        selectedCity = profileuser!.city?.name ?? "";
        cityid = profileuser!.city?.id?.toString() ?? "";

        emit(ProfileSuccess(profileuser: profileuser!));
      } else {
        emit(ProfileFailure(errMessage: 'No user data found'));
      }
    } on ServerException catch (e) {
      emit(ProfileFailure(errMessage: e.errModel.errorMessage));
    }
  }

  Future<void> updateProfile({XFile? image}) async {
    emit(EditProfileLoading());
    try {
      FormData formData = FormData.fromMap({
        "first_name": firstNameController.text,
        "last_name": lastNameController.text,
        "contact_phone": phoneController.text,
        "gender": selectedGender,
        "birth_date": selectedBirthYear,
        "job": jobController.text,
        "street": streetController.text,
        "city_id": int.tryParse(cityid) ?? 0,
        if (image != null)
          "image": await MultipartFile.fromFile(
            image.path,
            filename: image.name,
          ),
      });

      await api.post(
        EndPoints.editprofile,
        requiresToken: true,
        requiresLocale: true,
        data: formData,
        isFromData: true,
      );

      if (image != null) profilepic = image;
      emit(EditProfileSuccess());
    } on ServerException catch (e) {
      emit(EditProfileFailure(errMessage: e.errModel.errorMessage));
    }
  }

  void saveLocalProfilePic(XFile image) {
    profilepic = image;
  }
}
