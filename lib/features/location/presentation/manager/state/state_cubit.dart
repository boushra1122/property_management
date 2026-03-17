import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/features/location/data/models/state_model.dart';
import 'package:property_management/features/location/data/repo/location_repo.dart';

part 'state_state.dart';

class StateCubit extends Cubit<StateState> {
  final LocationRepo repo;
  List<StateModel>? _cachedStates;
  StateCubit(this.repo) : super(StateInitial());

  Future<void> getStates() async {
    if (_cachedStates != null) {
      emit(StateSuccess(_cachedStates!));
      return;
    }
    emit(StateLoading());
    try {
      final states = await repo.fetchStates();
      _cachedStates = states;
      emit(StateSuccess(states));
    } catch (e) {
      emit(StateFailure(e.toString()));
    }
  }
}
