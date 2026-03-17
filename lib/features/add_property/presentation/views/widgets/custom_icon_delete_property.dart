import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core/widgets/show_dialog_confirm_delete.dart';
import 'package:property_management/core1/utils/size_utils.dart';

class CustomIconDeleteProperty extends StatelessWidget {
  const CustomIconDeleteProperty({super.key, required this.onConfirm});
  final void Function() onConfirm;
  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: 'Delete Property',
      textStyle: Styles.styleBold10.copyWith(color: Colors.white),
      decoration: BoxDecoration(
        color: Colors.black87,
        borderRadius: BorderRadius.circular(8.h),
      ),
      preferBelow: false,
      verticalOffset: 30.h,
      child: IconButton(
        onPressed: () {
          showDialogConfirmDelete(context, onConfirm: onConfirm);
        },
        icon: Icon(FontAwesomeIcons.trash, size: 30.h, color: red),
      ),
    );
  }
}
