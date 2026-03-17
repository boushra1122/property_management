import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/add_property/presentation/views/widgets/my_property_office_card.dart';
import 'package:property_management/features/office/presentation/manager/office/office_cubit.dart';

class MyPropertyShareOfficeList extends StatelessWidget {
  final ScrollController scrollController;
  final Set<int> selectedOffices;
  final ValueChanged<int> onOfficeToggle;
  final List<int> excludedOffices;

  const MyPropertyShareOfficeList({
    super.key,
    required this.scrollController,
    required this.selectedOffices,
    required this.onOfficeToggle,
    required this.excludedOffices,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OfficeCubit, OfficeState>(
      builder: (context, state) {
        if (state is OfficeLoading || state is OfficeInitial) {
          return const Center(child: SpinKitFadingCircle(color: lightGreen));
        }
        if (state is OfficeFailure) {
          return Center(
            child: Text(
              'Failed to load offices.',
              style: Styles.styleSemiBold18.copyWith(color: red),
            ),
          );
        }
        if (state is OfficeSuccess || state is OfficeLoadingMore) {
          final offices = state is OfficeSuccess
              ? state.office
              : (state as OfficeLoadingMore).currentOffices;
          return offices.isEmpty
              ? ListView(
                  controller: scrollController,
                  physics: const AlwaysScrollableScrollPhysics(),
                  children: [
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.5,
                      child: Center(
                        child: Text(
                          'No offices found.',
                          style: Styles.styleSemiBold16.copyWith(color: red),
                        ),
                      ),
                    ),
                  ],
                )
              : Scrollbar(
                  controller: scrollController,
                  thickness: 13,
                  radius: const Radius.circular(12),
                  child: ListView.builder(
                    controller: scrollController,
                    itemCount:
                        offices.length + (state is OfficeLoadingMore ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index >= offices.length) {
                        return Padding(
                          padding: EdgeInsets.all(16.h),
                          child: SpinKitThreeBounce(
                            color: lightGreen,
                            size: 30.h,
                          ),
                        );
                      }
                      final office = offices[index];
                      return MyPropertyOfficeCard(
                        office: office,
                        isSelected: selectedOffices.contains(office.id),
                        isDisabled: excludedOffices.contains(office.id),
                        onTap: () => onOfficeToggle(office.id),
                      );
                    },
                  ),
                );
        }
        return const SizedBox();
      },
    );
  }
}
