import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/widgets/custom_button.dart';
import 'package:property_management/core/widgets/models/button_model.dart';
import 'package:property_management/core/widgets/show_message.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/add_property/presentation/manager/add_property/add_property_cubit.dart';
import 'package:property_management/features/add_property/presentation/views/widgets/add_property_done.dart';

class ConfirmButton extends StatelessWidget {
  final int selectedCount;
  final VoidCallback onConfirm;

  const ConfirmButton({
    super.key,
    required this.selectedCount,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AddPropertyCubit, AddPropertyState>(
      listener: (context, state) {
        if (state is AddPropertyWithOfficeSuccess) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => const AddPropertyDone(
                des: 'The property has been published with selected offices.',
                isEdit: true,
              ),
            ),
          );
        } else if (state is AddPropertyWithOfficeLoading) {
          SpinKitFadingCircle(color: lightGreen);
        } else if (state is AddPropertyWithOfficeFailure) {
          showSnackBar(context, 'Error: ${state.errorMessage}');
        }
      },
      builder: (context, state) {
        return Padding(
          padding: EdgeInsets.all(20.h),
          child: CustomButton(
            buttonModel: ButtonModel(
              onTap: onConfirm,
              text: selectedCount == 0 ? 'Skip' : 'Confirm($selectedCount)',
              color: kListColor2,
            ),
          ),
        );
      },
    );
  }
}
