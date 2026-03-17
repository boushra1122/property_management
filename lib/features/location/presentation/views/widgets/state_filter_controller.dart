import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/features/location/presentation/views/state_selector.dart';
import 'package:property_management/features/location/data/models/state_model.dart';
import 'package:property_management/features/location/presentation/manager/state/state_cubit.dart';

class StateFilterController extends StatelessWidget {
  final void Function(int) onStateSelected;

  const StateFilterController({required this.onStateSelected, super.key});

  @override
  Widget build(BuildContext context) {
    context.read<StateCubit>().getStates();
    return BlocBuilder<StateCubit, StateState>(
      builder: (context, state) {
        final isLoading = state is StateLoading;
        final List<StateModel> items = state is StateSuccess
            ? state.states
            : [];
        return StateSelector(
          items: items,
          isLoading: isLoading,
          selectedStateId: null,
          onSelected: (stateModel) => onStateSelected(stateModel.id),
        );
      },
    );
  }
}
