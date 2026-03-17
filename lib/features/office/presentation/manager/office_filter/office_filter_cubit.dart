import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'office_filter_state.dart';

class OfficeFilterCubit extends Cubit<OfficeFilterState> {
  OfficeFilterCubit() : super(const OfficeFilterState());

  void setStateId(int id) => emit(state.copyWith(stateId: id, cityId: null));
  void setCityId(int id) => emit(state.copyWith(cityId: id));
  void setRateRange(double min, double max) =>
      emit(state.copyWith(minRate: min, maxRate: max));
  void setSortColumn(String column) => emit(state.copyWith(sortColumn: column));
  void setSortDirection(String direction) =>
      emit(state.copyWith(sortDirection: direction));
}
