import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/core/widgets/custom_text_field.dart';
import 'package:property_management/core/widgets/models/text_field_model.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/auth/register/presentation/manager/RegisterFormState/register_form_state_cubit.dart';
import 'package:property_management/features/auth/register/presentation/views/widgets/city_register_controller.dart';
import 'package:property_management/features/auth/register/presentation/views/widgets/state_register_controller.dart';

class EnterLocationSection extends StatelessWidget {
  const EnterLocationSection({super.key, required this.streetController});

  final TextEditingController streetController;

  @override
  Widget build(BuildContext context) {
    final registerCubit = context.read<RegisterFormStateCubit>();
    return Column(
      children: [
        SizedBox(height: 20.h),
        StateRegisterController(registerCubit: registerCubit),
        SizedBox(height: 20.h),
        CityRegisterController(registerCubit: registerCubit),
        SizedBox(height: 20.h),
        CustomTextField(
          textFieldModel: TextFieldModel(
            hintText: 'Street :',
            controller: streetController,
          ),
        ),
      ],
    );
  }
}
