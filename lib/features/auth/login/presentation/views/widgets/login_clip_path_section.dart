import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/widgets/custom_text_button.dart';
import 'package:property_management/core/widgets/custom_text_field.dart';
import 'package:property_management/core/widgets/models/text_field_model.dart';
import 'package:property_management/features/auth/changepassword/presentation/views/forgetpassword_view.dart';

class LoginClipPathSection extends StatelessWidget {
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final double width;
  final double height;

  const LoginClipPathSection({
    super.key,
    required this.emailController,
    required this.passwordController,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTextField(
          textFieldModel: TextFieldModel(
            hintText: 'Email'.tr,
            controller: emailController,
            icon: FontAwesomeIcons.solidEnvelope,
            keyboardType: TextInputType.emailAddress,
          ),
        ),
        SizedBox(height: height * 0.03),
        CustomTextField(
          textFieldModel: TextFieldModel(
            hintText: 'Password'.tr,
            controller: passwordController,
            isPassword: true,
          ),
        ),
        SizedBox(height: height * 0.015),
        Align(
          alignment: Alignment.bottomLeft,
          child: CustomTextButton(
            text: 'Forget your password ?'.tr,
            textColor: darkGreen,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ForgetpasswordView()),
              );
            },
          ),
        ),
      ],
    );
  }
}
