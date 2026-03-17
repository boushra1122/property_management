import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core/widgets/custom_text_button.dart';
import 'package:property_management/core1/api/dio_consumer.dart';
import 'package:property_management/features/auth/register/data/repo/register_repo.dart';
import 'package:property_management/features/auth/register/presentation/views/register_page.dart';

class CustomAskAnAccount extends StatelessWidget {
  const CustomAskAnAccount({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("Don't have an account ?? ".tr, style: Styles.styleMedium16),
        CustomTextButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => RegisterPage(
                  registerRepo: RegisterRepo(api: DioConsumer(dio: Dio())),
                ),
              ),
            );
          },
          text: 'Register >>'.tr,
          textColor: darkGreen,
        ),
      ],
    );
  }
}
