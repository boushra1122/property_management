import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/widgets/network_image_widget.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/office/data/model/office_model.dart';
import 'package:property_management/features/office/presentation/views/widgets/office_info_item_section.dart';

class OfficeItem extends StatelessWidget {
  final OfficeModel office;

  const OfficeItem({super.key, required this.office});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.h),
      margin: EdgeInsets.only(bottom: 30.h, left: 20.h, right: 23.h),
      width: double.infinity,
      height: MediaQuery.sizeOf(context).height*0.18,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.h),
        boxShadow: [
          BoxShadow(
            color: shadowColor!,
            offset: const Offset(5, 7),
            blurRadius: 5,
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 40.h,
            backgroundColor: Colors.white,
            child: ClipOval(
              child: NetworkImageWidget(
                width: 80.h,
                height: 80.h,
                imageurl: office.image,
              ),
            ),
          ),
          SizedBox(width: 10.h),
          OfficeInfoItemSection(office: office),
        ],
      ),
    );
  }
}
