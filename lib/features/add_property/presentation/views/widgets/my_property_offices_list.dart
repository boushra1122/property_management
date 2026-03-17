import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core/widgets/icon_delete_section.dart';
import 'package:property_management/core/widgets/show_dialog_confirm_delete.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/add_property/data/model/my_property_details_model.dart';
import 'package:property_management/features/add_property/presentation/manager/my_property_details/my_property_details_cubit.dart';
import 'package:property_management/features/office/presentation/views/office_details_page.dart';

class MyPropertyOfficesList extends StatelessWidget {
  final List<PropertyOffice> offices;
  final bool state;
  final int? propertyId;
  const MyPropertyOfficesList({
    super.key,
    required this.offices,
    required this.state,
    this.propertyId,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ...offices.map((officeData) {
          return Stack(
            children: [
              Card(
                borderOnForeground: true,
                color: Colors.white,
                shadowColor: shadowColor,
                elevation: 9,
                margin: EdgeInsets.all(20.h),
                child: Padding(
                  padding: EdgeInsets.all(8.h),
                  child: Column(
                    spacing: 5.h,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) {
                                return OfficeDetailsPage(
                                  id: officeData.office.id,
                                );
                              },
                            ),
                          );
                        },
                        child: Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: Colors.white,
                              radius: 28.h,
                              backgroundImage: NetworkImage(
                                officeData.office.image,
                              ),
                            ),
                            SizedBox(width: 8.h),
                            Expanded(
                              child: Text(
                                officeData.office.name,
                                style: Styles.styleBold16,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        "Status : ${officeData.status}",
                        style: Styles.styleRegular14.copyWith(
                          color: darkGreen2,
                        ),
                      ),
                      if (officeData.price != null)
                        Text(
                          "Price : ${officeData.price} ${officeData.currency ?? ''}",
                          style: Styles.styleRegular14,
                        ),
                      if (officeData.views != null)
                        Text(
                          "Views : ${officeData.views}",
                          style: Styles.styleRegular14,
                        ),
                      if (officeData.commissionType?.isNotEmpty ?? false)
                        Text(
                          "Commission Type : ${officeData.commissionType}",
                          style: Styles.styleRegular14,
                        ),
                      if (officeData.value != null)
                        Text(
                          "Commission Value : ${officeData.value}",
                          style: Styles.styleRegular14,
                        ),
                      Text(
                        'Added : ${DateFormat('yyyy-MM-dd   HH:mm').format(DateTime.parse(officeData.createdAt))}',
                        style: Styles.styleRegular16.copyWith(
                          color: lightGreen,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              state == true
                  ? Positioned(
                      right: 15.h,
                      top: 10.h,
                      child: IconDeleteSection(
                        text: 'un share',
                        onPressed: () {
                          showDialogConfirmDelete(
                            context,
                            onConfirm: () {
                              final cubit = context
                                  .read<MyPropertyDetailsCubit>();
                              cubit.deleteShareWithOffice(
                                officeData.propertyOfficeId,
                              );
                            },
                          );
                        },
                      ),
                    )
                  : SizedBox(),
            ],
          );
        }),
      ],
    );
  }
}
