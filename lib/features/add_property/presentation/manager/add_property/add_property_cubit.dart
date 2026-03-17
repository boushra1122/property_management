import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/features/add_property/data/model/add_property_request_model.dart';
import 'package:property_management/features/add_property/data/model/add_with_office_request_model.dart';
import 'package:property_management/features/add_property/data/repo/add_property_repo.dart';

part 'add_property_state.dart';

class AddPropertyCubit extends Cubit<AddPropertyState> {
  final AddPropertyRepo repo;

  AddPropertyCubit(this.repo) : super(AddPropertyInitial());

  Future<void> postProperty(AddPropertyRequestModel model) async {
    emit(AddPropertyLoading());
    try {
      final int propertyId = await repo.addProperty(model);
      emit(AddPropertySuccess(propertyAddedId: propertyId));
    } catch (e) {
      emit(AddPropertyFailure(e.toString()));
    }
  }

  Future<void> postPropertyWithOffice(
    AddWithOfficeRequestModel model,
    int propertyId,
  ) async {
    emit(AddPropertyWithOfficeLoading());
    try {
      await repo.shareWithOffice(model, propertyId);
      emit(AddPropertyWithOfficeSuccess());
    } catch (e) {
      emit(AddPropertyWithOfficeFailure(e.toString()));
    }
  }
}
