// features/auth/changepassword/presentation/views/widgets/changepassword_view_body.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/core1/widgets/custom_text_input.dart';
import 'package:property_management/features/auth/changeemail/presentation/views/widgets/forgetcurrentpassword_view_body.dart';
import 'package:property_management/features/auth/changepassword/presentation/manager/cubit/changepassword_cubit.dart';
import 'package:property_management/features/auth/changepassword/presentation/views/successpassword_view.dart';
import 'package:property_management/features/auth/changepassword/presentation/views/widgets/changepasswordbutton_view_body.dart';
import 'package:property_management/features/auth/changepassword/presentation/views/widgets/headercreatpassword_view_body.dart';

class ChangepasswordViewBody extends StatefulWidget {
  const ChangepasswordViewBody({super.key});

  @override
  State<ChangepasswordViewBody> createState() => _ChangepasswordViewBodyState();
}

class _ChangepasswordViewBodyState extends State<ChangepasswordViewBody> {
  late final ChangepasswordCubit changepasswordCubit;

  @override
  void initState() {
    super.initState();

    changepasswordCubit = context.read<ChangepasswordCubit>();
    changepasswordCubit.resetPasswordFields();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ChangepasswordCubit, ChangepasswordState>(
      listener: (context, state) {
        if (state is ChangepasswordSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
             SnackBar(content: Text("Reset New password Successfully".tr)),
          );
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => SuccesspasswordView()),
          );
        } else if (state is ChangepasswordFailure) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.errMessage)));
        }
      },
      builder: (context, state) {
        return Scaffold(
          body: Padding(
            padding: const EdgeInsets.all(20.0),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 110.h),
                  HeadercreatpasswordViewBody(),
                  SizedBox(height: 30.h),
                  CustomTextInput(
                    obscureText: true,
                    controller: changepasswordCubit.newpassword,
                    hintText: "New password".tr,
                    hintTextColor: appTheme.colorFF4D6A,
                    keyboardType: TextInputType.visiblePassword,
                    fillColor: appTheme.gray50,
                    height: 60.h,
                    textColor: appTheme.blackCustom,
                    borderColor: appTheme.green255,
                    focusColor: appTheme.green255,
                    borderWidth: 2,
                  ),
                  SizedBox(height: 20.h),
                  CustomTextInput(
                    obscureText: true,
                    controller: changepasswordCubit.confirmpasseord,
                    hintText: "Confirm password".tr,
                    hintTextColor: appTheme.colorFF4D6A,
                    keyboardType: TextInputType.visiblePassword,
                    fillColor: appTheme.gray50,
                    height: 60.h,
                    textColor: appTheme.blackCustom,
                    borderColor: appTheme.green255,
                    focusColor: appTheme.green255,
                    borderWidth: 2,
                  ),
                  SizedBox(height: 20.h),
                  CustomTextInput(
                    controller: changepasswordCubit.currentpasseord,
                    hintText: "current password".tr,
                    hintTextColor: appTheme.colorFF4D6A,
                    keyboardType: TextInputType.visiblePassword,
                    fillColor: appTheme.gray50,
                    height: 60.h,
                    textColor: appTheme.blackCustom,
                    borderColor: appTheme.green255,
                    focusColor: appTheme.green255,
                    borderWidth: 2,
                  ),
                  SizedBox(height: 8.h),
                  ForgetcurrentpasswordViewBody(),
                  SizedBox(height: 40.h),
                  state is ChangepasswordLoading
                      ? const Center(child: SpinKitFadingCircle(color: lightGreen))
                      : ChangepasswordbuttonViewBody(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
