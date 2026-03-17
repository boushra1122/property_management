import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core/widgets/custom_button.dart';
import 'package:property_management/core/widgets/models/button_model.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/auth/login/presentation/views/login_page.dart';

class ShowScreenToLogin extends StatelessWidget {
  const ShowScreenToLogin({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.h),
      child: Center(
        child: Stack(
          children: [
            Row(
              children: [
                Image.asset(
                  'assets/image/18.png',
                  height: MediaQuery.sizeOf(context).height * 0.5,
                  width: MediaQuery.sizeOf(context).height * 0.25,
                ),
                Padding(
                  padding: EdgeInsets.only(bottom: 100.h),
                  child: Text('Log in !', style: Styles.styleBold24),
                ),
              ],
            ),
            Positioned(
              bottom: 60.h,
              right: 0,
              child: Column(
                children: [
                  Text(
                    'to enjoy\n additional features\n in our app.',
                    style: Styles.styleSemiBold18,
                  ),
                  SizedBox(height: 30.h),
                  CustomButton(
                    buttonModel: ButtonModel(
                      text: 'Login',
                      color: kListColor,
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return LoginPage();
                            },
                          ),
                        );
                      },
                    ),
                    fontSize: 20.h,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
