import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/features/auth/register/presentation/manager/RegisterFormState/register_form_state_cubit.dart';
import 'package:property_management/features/location/data/models/state_model.dart';
import 'package:property_management/features/location/presentation/manager/city/city_cubit.dart';
import 'package:property_management/features/location/presentation/manager/state/state_cubit.dart';
import 'package:property_management/features/location/presentation/views/state_selector.dart';

class StateRegisterController extends StatelessWidget {
  final RegisterFormStateCubit registerCubit;

  const StateRegisterController({super.key, required this.registerCubit});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StateCubit, StateState>(
      builder: (context, state) {
        final stateCubit = context.read<StateCubit>();
        if (state is StateInitial) {
          stateCubit.getStates();
        }
        return StateSelector(
          items: state is StateSuccess ? state.states : [],
          isLoading: state is StateLoading,
          selectedStateId: registerCubit.state.stateId,
          onSelected: (StateModel selected) {
            registerCubit.selectState(selected.name, selected.id);
            context.read<CityCubit>().getCitiesByState(id: selected.id);
          },
        );
      },
    );
  }
}
