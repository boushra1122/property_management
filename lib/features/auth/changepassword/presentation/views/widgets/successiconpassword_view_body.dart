// features/user/changepassword/presentation/views/widgets/successiconpassword_view_body.dart
import 'package:flutter/material.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core1/utils/size_utils.dart';

class SuccessiconpasswordViewBody extends StatelessWidget {
  const SuccessiconpasswordViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120.h,
      height: 120.h,
      child: PhysicalShape(
        clipper: ShapeBorderClipper(
          shape: StarBorder(
            points: 12, 
            pointRounding: 0.9,
          ),
        ),
        color: appTheme.colorFF4D6A,
        elevation: 4,
        child: Center(
          child: Icon(Icons.check, size: 48, color: appTheme.whiteCustom),
        ),
      ),
    );
  }
}
