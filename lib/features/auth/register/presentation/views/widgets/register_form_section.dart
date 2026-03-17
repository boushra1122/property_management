import 'package:flutter/material.dart';
import 'package:property_management/features/auth/register/presentation/views/widgets/date_picker.dart';
import 'package:property_management/features/auth/register/presentation/views/widgets/radio_tile_select_section.dart';
import 'package:property_management/features/auth/register/presentation/views/widgets/register_personal_data_section.dart';

class RegisterFormSection extends StatelessWidget {
  final TextEditingController firstNameController;
  final TextEditingController lastNameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController passwordConfirmController;
  final TextEditingController numberController;
  final TextEditingController jobController;
  final TextEditingController streetController;
  final String? selectedGender;
  final Function(String?) onGenderChanged;
  final Function(String name, int id) onStateChanged;
  final Function(String name, int id) onCityChanged;

  const RegisterFormSection({
    super.key,
    required this.firstNameController,
    required this.lastNameController,
    required this.emailController,
    required this.passwordController,
    required this.passwordConfirmController,
    required this.numberController,
    required this.jobController,
    required this.streetController,
    required this.selectedGender,
    required this.onGenderChanged,
    required this.onStateChanged,
    required this.onCityChanged,
  });

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    return Column(
      children: [
        RegisterPersonalDataSection(
          firstNameController: firstNameController,
          lastNameController: lastNameController,
          emailController: emailController,
          passwordController: passwordController,
          passwordConfirmController: passwordConfirmController,
          numberController: numberController,
          jobController: jobController,
          streetController: streetController,
        ),
        RadioTileSelectSection(
          groupValue: selectedGender,
          value1: 'Male',
          value2: 'Female',
          onChanged: onGenderChanged,
        ),
        SizedBox(height: h * 0.02),
        const DatePicker(),
      ],
    );
  }
}
