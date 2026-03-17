import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core/widgets/custom_text_field.dart';
import 'package:property_management/core/widgets/models/text_field_model.dart';
import 'package:property_management/core1/utils/size_utils.dart';

class CustomConfirmDialog extends StatelessWidget {
  const CustomConfirmDialog({
    super.key,
    required this.title,
    required this.content,
    required this.icon,
    required this.onConfirm,
    this.confirmText = "Confirm",
    this.cancelText = "Cancel",
    required this.sizeIcon,
    this.showTextField = false,
  });

  final String title;
  final String content;
  final IconData icon;
  final VoidCallback onConfirm;
  final String confirmText;
  final String cancelText;
  final double sizeIcon;
  final bool showTextField;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topCenter,
        children: [
          Padding(
            padding: EdgeInsets.only(
              top: 40.h,
              left: 20.h,
              right: 20.h,
              bottom: 20.h,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(title, style: Styles.styleBold22),
                SizedBox(height: 12.h),
                Text(
                  content,
                  style: Styles.styleMedium16,
                  textAlign: TextAlign.center,
                ),
                if (showTextField) ...[
                  SizedBox(height: 25.h),
                  CustomTextField(
                    textFieldModel: TextFieldModel(
                      hintText: 'Enter the reason :',
                    ),
                  ),
                ],
                SizedBox(height: 25.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text(
                        cancelText,
                        style: Styles.styleBold16.copyWith(color: darkGreen),
                      ),
                    ),
                    TextButton(
                      onPressed: onConfirm,
                      child: Text(
                        confirmText,
                        style: Styles.styleBold16.copyWith(color: red),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Positioned(
            top: -40.h,
            child: CircleAvatar(
              radius: 40.h,
              backgroundColor: Colors.white,
              child: Icon(icon, color: red, size: sizeIcon.h),
            ),
          ),
        ],
      ),
    );
  }
}
