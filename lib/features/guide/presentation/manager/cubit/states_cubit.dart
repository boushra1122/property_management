// features/guide/presentation/manager/cubit/states_cubit.dart
// ignore_for_file: public_member_api_docs, sort_constructors_first
// ignore: depend_on_referenced_packages
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:property_management/core1/api/api_consumer.dart';
import 'package:property_management/core1/api/end_points.dart';
import 'package:property_management/core1/errors/exception.dart';
import 'package:property_management/features/guide/data/model/statesmodel.dart';

part 'states_state.dart';

class StatesCubit extends Cubit<StatesState> {
  ApiConsumer api;
  StatesCubit(this.api) : super(StatesInitial());

  fetchstates() async {
    try {
      final response = await api.get(
        EndPoints.fetchstates,
        requiresToken: false,
        requiresLocale: true,
      );
      final statesmodel = StatesModel.fromJson(response);
      final List<States> statesList = statesmodel.data?.states ?? [];
      emit(StatesSuccess(statesList: statesList));
    } on ServerException catch (e) {
      emit(StatesFailure(errMessage: e.errModel.errorMessage));
    }
  }
}
