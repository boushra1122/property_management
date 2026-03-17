// features/auth/Editprofile&setting/presentation/views/widgets/dropdownlocation_view_body.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/features/guide/data/model/statesmodel.dart';
import 'package:property_management/features/guide/presentation/manager/cubit/states_cubit.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/core1/utils/styles.dart';
import 'package:property_management/features/auth/Editprofile&setting/presentation/manager/cubit/profile_cubit.dart';

class DropdownLocationViewBody extends StatefulWidget {
  final String cityValue;
  final ValueChanged<String> cityOnSelected;
  const DropdownLocationViewBody({
    super.key,
    required this.cityValue,
    required this.cityOnSelected,
  });

  @override
  State<DropdownLocationViewBody> createState() =>
      _DropdownLocationViewBodyState();
}

class _DropdownLocationViewBodyState extends State<DropdownLocationViewBody> {
  List<States> statesList = [];

  @override
  void initState() {
    super.initState();
    context.read<StatesCubit>().fetchstates();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<StatesCubit, StatesState>(
      listener: (context, state) {
        if (state is StatesFailure) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.errMessage)));
        }
      },
      builder: (context, state) {
        if (state is StatesSuccess) {
          final uniqueStates = <String, States>{};
          for (var s in state.statesList) {
            if (s.name != null) uniqueStates[s.name!] = s;
          }
          statesList = uniqueStates.values.toList();
        }

        String? dropdownValue =
            statesList.any((s) => s.name == widget.cityValue)
            ? widget.cityValue
            : null;

        return GestureDetector(
          onTap: () => _showLocationDropdown(dropdownValue ?? ''),
          child: Container(
            height: 40.h,
            decoration: BoxDecoration(
              border: Border.all(color: appTheme.green133),
              borderRadius: BorderRadius.circular(10.h),
            ),
            padding: EdgeInsets.symmetric(horizontal: 12.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  dropdownValue ?? 'Select City',
                  style: TextStyleHelper.instance.body12.copyWith(
                    height: 1.25,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(right: 8.h),
                  child: Icon(
                    Icons.location_on,
                    size: 20.h,
                    color: appTheme.green133,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showLocationDropdown(String selectedCity) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      builder: (context) {
        return Container(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.6,
          ),
          decoration: BoxDecoration(
            color: appTheme.whiteCustom,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(16.h),
                decoration: BoxDecoration(
                  color: appTheme.green133,
                  borderRadius: const BorderRadius.only(
                    bottomRight: Radius.circular(50),
                  ),
                ),
                child: Center(
                  child: Text(
                    'Select Your City',
                    style: TextStyle(
                      color: appTheme.whiteCustom,
                      fontWeight: FontWeight.bold,
                      fontSize: 16.h,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              Expanded(
                child: ListView.builder(
                  itemCount: statesList.length,
                  itemBuilder: (context, index) {
                    final state = statesList[index];
                    return ListTile(
                      leading: Icon(
                        Icons.location_city,
                        size: 28.h,
                        color: appTheme.green133,
                      ),
                      title: Text(
                        state.name ?? '',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      trailing: selectedCity == state.name
                          ? Icon(Icons.check_box, color: appTheme.colorFF4C5B)
                          : const Icon(Icons.check_box_outline_blank),
                      onTap: () {
                        final cubit = context.read<ProfileCubit>();

                        cubit.selectedCity = state.name ?? '';

                        cubit.cityid = state.id?.toString() ?? '';

                        print("Selected City Name: ${cubit.selectedCity}");
                        print("Selected City ID: ${cubit.cityid}");

                        widget.cityOnSelected(state.name ?? '');

                        Navigator.pop(context);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
