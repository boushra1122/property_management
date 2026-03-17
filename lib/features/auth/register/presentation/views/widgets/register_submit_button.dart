import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/widgets/models/button_model.dart';
import 'package:property_management/core/widgets/custom_button.dart';
import 'package:property_management/core/widgets/show_message.dart';
import 'package:property_management/features/auth/Otp/presentation/views/otpvertication_view.dart';
import 'package:property_management/features/auth/login/presentation/views/login_page.dart';
import 'package:property_management/features/auth/register/presentation/manager/register/register_cubit.dart';

class RegisterSubmitButton extends StatelessWidget {
  final VoidCallback onTap;
  final String email;

  const RegisterSubmitButton({
    super.key,
    required this.onTap,
    required this.email,
  });

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RegisterCubit, RegisterState>(
      listener: (context, state) {
        if (state is RegisterSuccess) {
          showSnackBar(context, 'Registered successfully');
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => OtpverticationView(
                email: email,
                onNext: (context) async {
                  if (!context.mounted) return;
                  await Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => LoginPage()),
                  );
                },
              ),
            ),
          );
        } else if (state is RegisterFailure) {
          showSnackBar(context, state.errorMessage);
        }
      },
      builder: (context, state) {
        return state is RegisterLoading
            ? SpinKitFadingCircle(color: lightGreen)
            : CustomButton(
                buttonModel: ButtonModel(
                  text: 'Register',
                  color: kListColor,
                  onTap: onTap,
                ),
              );
      },
    );
  }
}
