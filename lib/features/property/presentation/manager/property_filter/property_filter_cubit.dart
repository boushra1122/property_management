import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/features/property/data/models/property_filter_options.dart';
part 'property_filter_state.dart';

class PropertyFilterCubit extends Cubit<PropertyFilterState> {
  PropertyFilterCubit() : super(const PropertyFilterState());

  void setStateId(int? id) => emit(state.copyWith(stateId: id));
  void setCityId(int? id) => emit(state.copyWith(cityId: id));
  void setProcedureType(String? val) =>
      emit(state.copyWith(procedureType: val, ownershipType: null));
  void setOwnershipType(String? val) =>
      emit(state.copyWith(ownershipType: val));
  void setCurrency(String? val) => emit(state.copyWith(currency: val));
  void setSortColumn(String? val) => emit(state.copyWith(sortColumn: val));
  void setSortDirection(String? val) =>
      emit(state.copyWith(sortDirection: val));
  void setPriceMin(String? val) => emit(state.copyWith(priceMin: val));
  void setPriceMax(String? val) => emit(state.copyWith(priceMax: val));
  void setAreaMin(String? val) => emit(state.copyWith(areaMin: val));
  void setAreaMax(String? val) => emit(state.copyWith(areaMax: val));
}
