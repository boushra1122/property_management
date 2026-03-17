import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/office/data/model/office_model.dart';
import 'package:property_management/features/office/presentation/manager/office/office_cubit.dart';
import 'package:property_management/features/office/presentation/views/office_details_page.dart';
import 'package:property_management/features/office/presentation/views/widgets/office_item.dart';

class OfficeListView extends StatelessWidget {
  final List<OfficeModel> offices;
  final ScrollController controller;
  const OfficeListView({
    super.key,
    required this.offices,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Scrollbar(
      controller: controller,
      trackVisibility: true,
      thickness: 10,
      radius: Radius.circular(18.h),
      interactive: true,
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        controller: controller,
        itemCount: offices.length + 1,
        itemBuilder: (context, index) {
          if (index < offices.length) {
            final office = offices[index];
            return Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return OfficeDetailsPage(id: office.id);
                      },
                    ),
                  );
                },
                child: OfficeItem(office: office),
              ),
            );
          } else {
            final isLoadingMore =
                context.watch<OfficeCubit>().state is OfficeLoadingMore;
            return isLoadingMore
                ? Padding(
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    child: Center(
                      child: SpinKitFadingCircle(color: lightGreen),
                    ),
                  )
                : const SizedBox();
          }
        },
      ),
    );
  }
}
