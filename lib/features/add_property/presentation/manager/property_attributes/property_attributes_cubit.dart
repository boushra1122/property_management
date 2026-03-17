import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/features/add_property/data/model/property_attribute_model.dart';
import 'package:property_management/features/add_property/data/repo/add_property_repo.dart';

part 'property_attributes_state.dart';

class PropertyAttributesCubit extends Cubit<PropertyAttributesState> {
  final AddPropertyRepo repo;
  PropertyAttributesCubit(this.repo) : super(PropertyAttributesInitial());

  Future<void> getAttributesByTypeId(int typeId) async {
    emit(PropertyAttributesLoading());
    try {
      final response = await repo.fetchAttributesByType(typeId);
      emit(PropertyAttributesSuccess(response));
    } catch (e) {
      emit(PropertyAttributesFailure(e.toString()));
    }
  }
}
