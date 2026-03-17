import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:property_management/core/widgets/custom_text_field.dart';
import 'package:property_management/core/widgets/models/text_field_model.dart';
import 'package:property_management/features/auth/register/presentation/views/widgets/enter_location_section.dart';

class RegisterPersonalDataSection extends StatelessWidget {
  final TextEditingController firstNameController;
  final TextEditingController lastNameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController passwordConfirmController;
  final TextEditingController numberController;
  final TextEditingController jobController;
  final TextEditingController streetController;

  const RegisterPersonalDataSection({
    super.key,
    required this.firstNameController,
    required this.lastNameController,
    required this.emailController,
    required this.passwordController,
    required this.numberController,
    required this.jobController,
    required this.passwordConfirmController,
    required this.streetController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTextField(
          textFieldModel: TextFieldModel(
            hintText: 'First Name :',
            controller: firstNameController,
          ),
        ),
        const SizedBox(height: 25),
        CustomTextField(
          textFieldModel: TextFieldModel(
            hintText: 'Last Name :',
            controller: lastNameController,
          ),
        ),
        const SizedBox(height: 25),
        CustomTextField(
          textFieldModel: TextFieldModel(
            hintText: 'Email :',
            icon: FontAwesomeIcons.solidEnvelope,
            keyboardType: TextInputType.emailAddress,
            controller: emailController,
          ),
        ),
        const SizedBox(height: 25),
        CustomTextField(
          textFieldModel: TextFieldModel(
            hintText: 'Password :',
            isPassword: true,
            controller: passwordController,
          ),
        ),
        const SizedBox(height: 25),
        CustomTextField(
          textFieldModel: TextFieldModel(
            hintText: 'Confirm Password :',
            isPassword: true,
            controller: passwordConfirmController,
            confirmAgainst: passwordController,
          ),
        ),
        const SizedBox(height: 25),
        CustomTextField(
          textFieldModel: TextFieldModel(
            hintText: 'Number :',
            icon: FontAwesomeIcons.phone,
            keyboardType: TextInputType.numberWithOptions(),
            controller: numberController,
          ),
        ),
        const SizedBox(height: 25),
        CustomTextField(
          textFieldModel: TextFieldModel(
            hintText: 'Your Job :',
            controller: jobController,
          ),
        ),
        EnterLocationSection(streetController: streetController),
        const SizedBox(height: 40),
      ],
    );
  }
}
