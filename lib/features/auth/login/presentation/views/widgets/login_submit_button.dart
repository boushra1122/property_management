import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/widgets/models/button_model.dart';
import 'package:property_management/core/widgets/custom_button.dart';
import 'package:property_management/core/widgets/show_message.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/auth/login/presentation/manager/login/login_cubit.dart';
import 'package:property_management/features/home/presentation/views/widgets/zoom_drawer_page.dart';

class LoginSubmitButton extends StatelessWidget {
  const LoginSubmitButton({super.key, this.onTap});
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(25.h),
      child: BlocConsumer<LoginCubit, LoginState>(
        listener: (context, state) {
          if (state is LoginSuccess) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => ZoomDrawerPage()),
            );
          } else if (state is LoginFailure) {
            showSnackBar(context, state.errorMessage);
          }
        },
        builder: (context, state) {
          return state is LoginLoading
              ? SpinKitFadingCircle(color: lightGreen)
              : CustomButton(
                  buttonModel: ButtonModel(
                    text: 'Login'.tr,
                    color: kListColor,
                    onTap: onTap,
                  ),
                );
        },
      ),
    );
  }
}
