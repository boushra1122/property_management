import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:property_management/core/widgets/custom_confirm_dialog.dart';
import 'package:property_management/core1/utils/size_utils.dart';

void showDialogConfirmDelete(
  BuildContext context, {
  required void Function() onConfirm,
}) {
  showDialog(
    context: context,
    builder: (context) => CustomConfirmDialog(
      title: 'Cancellation',
      content: 'Are you sure you want to do this ?',
      icon: FontAwesomeIcons.xmark,
      onConfirm: onConfirm,
      confirmText: 'Confirm',
      cancelText: 'Cancel',
      sizeIcon: 50.h,
    ),
  );
}
