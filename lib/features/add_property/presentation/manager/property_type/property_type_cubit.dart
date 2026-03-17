import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/features/add_property/data/model/property_type_model.dart';
import 'package:property_management/features/add_property/data/repo/add_property_repo.dart';

part 'property_type_state.dart';

class PropertyTypeCubit extends Cubit<PropertyTypeState> {
  final AddPropertyRepo repo;
  List<List<PropertyTypeModel>>? _cachedPropertyTypes;
  PropertyTypeCubit(this.repo) : super(PropertyTypeInitial());

  Future<void> getPropertyType() async {
    if (_cachedPropertyTypes != null) {
      emit(PropertyTypeSuccess(propertyType: _cachedPropertyTypes!));
      return;
    }
    emit(PropertyTypeLoading());
    try {
      final propertyType = await repo.fetchPropertyType();
      _cachedPropertyTypes = propertyType;
      emit(PropertyTypeSuccess(propertyType: propertyType));
    } catch (e) {
      emit(PropertyTypeFailure(e.toString()));
    }
  }
}
