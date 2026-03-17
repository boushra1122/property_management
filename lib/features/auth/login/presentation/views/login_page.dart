import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core/widgets/custom_text_button.dart';
import 'package:property_management/features/home/presentation/views/widgets/zoom_drawer_page.dart';
import 'package:property_management/features/auth/login/data/model/login_model.dart';
import 'package:property_management/features/auth/login/presentation/manager/login/login_cubit.dart';
import 'package:property_management/features/auth/login/presentation/views/widgets/custom_ask_an_account.dart';
import 'package:property_management/features/auth/login/presentation/views/widgets/custom_chechbox_list_tile.dart';
import 'package:property_management/features/auth/login/presentation/views/widgets/login_clip_path_section.dart';
import 'package:property_management/features/auth/login/presentation/views/widgets/login_submit_button.dart';
import 'package:property_management/features/auth/login/presentation/views/widgets/upper_waves_section_login.dart';
import 'package:property_management/features/notification/data/notification_service.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool isRememberMe = false;

  LoginModel buildLoginModel(String fcmToken) {
    return LoginModel(
      email: emailController.text.trim(),
      password: passwordController.text,
      rememberMe: isRememberMe,
      fcmToken: fcmToken,
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void onLoginPressed() async {
    final isValid = formKey.currentState!.validate();
    if (!isValid) return;
    String? fcmToken = await NotificationService.getDeviceToken();
    final request = buildLoginModel(fcmToken ?? "");
    context.read<LoginCubit>().postLogin(request);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;

    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        resizeToAvoidBottomInset: true,
        body: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: height),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  UpperWavesSectionLogin(),
                  SizedBox(height: height * 0.04),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.06),
                    child: Form(
                      key: formKey,
                      child: LoginClipPathSection(
                        emailController: emailController,
                        passwordController: passwordController,
                        width: width,
                        height: height,
                      ),
                    ),
                  ),
                  SizedBox(height: height * 0.07),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                    child: CustomCheckboxListTile(
                      text: 'Remember Me'.tr,
                      textStyle: Styles.styleMedium16,
                      value: isRememberMe,
                      onChanged: (value) {
                        setState(() {
                          isRememberMe = value ?? false;
                        });
                      },
                    ),
                  ),
                  SizedBox(height: height * 0.02),
                  LoginSubmitButton(onTap: onLoginPressed),
                  SizedBox(height: height * 0.01),
                  CustomAskAnAccount(),
                  SizedBox(height: height * 0.01),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                    child: CustomTextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ZoomDrawerPage(),
                          ),
                        );
                      },
                      text: 'Continue as Guest >>'.tr,
                      textColor: darkGreen,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
