import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/features/add_property/data/model/my_property_details_model.dart';
import 'package:property_management/features/add_property/data/model/update_property_request_model.dart';
import 'package:property_management/features/add_property/data/repo/add_property_repo.dart';

part 'my_property_details_state.dart';

class MyPropertyDetailsCubit extends Cubit<MyPropertyDetailsState> {
  final AddPropertyRepo repo;
  MyPropertyDetailsModel? property;
  MyPropertyDetailsCubit(this.repo) : super(MyPropertyDetailsInitial());

  Future<void> getMyPropertyDetails(int id) async {
    try {
      emit(MyPropertyDetailsLoading());
      final property = await repo.fetchMyPropertyDetails(id);
      emit(MyPropertyDetailsSuccess(property));
    } catch (e) {
      emit(MyPropertyDetailsFailure(e.toString()));
    }
  }

  Future<void> deleteMyProperty(int id) async {
    try {
      emit(DeleteMyPropertyLoading());
      await repo.cancelMyProperty(id);
      emit(DeleteMyPropertySuccess());
    } catch (e) {
      emit(DeleteMyPropertyFailure(e.toString()));
    }
  }

  Future<void> deleteShareWithOffice(int id) async {
    try {
      emit(DeleteShareWithOfficeLoading());
      await repo.cancelShareWithOffice(id);
      emit(DeleteShareWithOfficeSuccess());
    } catch (e) {
      emit(DeleteShareWithOfficeFailure(e.toString()));
    }
  }

  Future<void> deleteImageFromMyProperty(int id) async {
    try {
      emit(DeleteImageFromMyPropertyLoading());
      await repo.cancelImageFromMyProperty(id);
      emit(DeleteImageFromMyPropertySuccess());
    } catch (e) {
      emit(DeleteImageFromMyPropertyFailure(e.toString()));
    }
  }

  Future<void> deleteVideoFromMyProperty(int id) async {
    try {
      emit(DeleteVideoFromMyPropertyLoading());
      await repo.cancelVideoFromMyProperty(id);
      emit(DeleteVideoFromMyPropertySuccess());
    } catch (e) {
      emit(DeleteVideoFromMyPropertyFailure(e.toString()));
    }
  }

  Future<void> updateProperty(
    UpdatePropertyRequestModel model,
    int propertyId,
  ) async {
    emit(UpdatePropertyLoading());
    try {
      await repo.editProperty(model, propertyId);
      emit(UpdatePropertySuccess());
    } catch (e) {
      emit(UpdatePropertyFailure(e.toString()));
    }
  }
}
