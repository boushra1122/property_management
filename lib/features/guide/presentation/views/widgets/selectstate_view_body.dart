// features/guide/presentation/views/widgets/selectstate_view_body.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core/widgets/show_message.dart';
import 'package:property_management/features/guide/data/model/statesmodel.dart';
import 'package:property_management/features/guide/presentation/manager/cubit/guide_cubit.dart';
import 'package:property_management/features/guide/presentation/manager/cubit/states_cubit.dart';

class SelectstateViewBody extends StatelessWidget {
  const SelectstateViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<StatesCubit>().fetchstates();

    return BlocConsumer<StatesCubit, StatesState>(
      listener: (context, state) {
        if (state is StatesFailure) {
          showSnackBar(context, state.errMessage);
        }
      },
      builder: (context, state) {
        List<States> statesList = [];

        if (state is StatesSuccess) {
          statesList = state.statesList;
        }

        return PopupMenuButton<String>(
          color: Colors.white,
          icon: Icon(Icons.more_vert, color: appTheme.colorFF4D6A, size: 30),
          onSelected: (value) {
            final stateId = int.tryParse(value.toString());
            if (stateId != null) {
              context.read<GuideCubit>().fetchCitiesByState(stateId: stateId);
            }
          },
          itemBuilder: (context) => [
            PopupMenuItem<String>(
              enabled: false,
              child: Text(
                'Select City by State',
                style: Styles.styleRegular13.copyWith(
                  color: darkGreen,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const PopupMenuDivider(),
            if (state is StatesLoading)
              const PopupMenuItem<String>(
                enabled: false,
                child: Center(
                  child: Padding(
                    padding: EdgeInsets.all(8.0),
                    child: SpinKitFadingCircle(color: lightGreen),
                  ),
                ),
              )
            else
              ...statesList.map(
                (state) => PopupMenuItem<String>(
                  value: state.id?.toString() ?? '',
                  child: Text(state.name ?? ''),
                ),
              ),
          ],
        );
      },
    );
  }
}
