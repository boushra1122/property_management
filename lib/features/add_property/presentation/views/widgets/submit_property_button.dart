import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:property_management/core/widgets/custom_button.dart';
import 'package:property_management/core/widgets/models/button_model.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core1/utils/size_utils.dart';

class SubmitPropertyButton extends StatelessWidget {
  final VoidCallback onSubmit;
  final bool isLoading;

  const SubmitPropertyButton({
    super.key,
    required this.onSubmit,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? const Center(child: SpinKitFadingCircle(color: lightGreen))
        : CustomButton(
            fontSize: 20.h,
            buttonModel: ButtonModel(
              onTap: onSubmit,
              text: 'Confirm',
              color: kListColor,
            ),
          );
  }
}
