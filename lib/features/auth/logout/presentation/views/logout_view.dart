// features/auth/logout/presentation/views/logout_view.dart
import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core/widgets/custom_confirm_dialog.dart';
import 'package:property_management/core/widgets/show_message.dart';
import 'package:property_management/features/auth/login/presentation/views/login_page.dart';
import 'package:property_management/features/auth/logout/presentation/manager/logout_cubit.dart';

class LogoutView extends StatelessWidget {
  const LogoutView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<LogoutCubit, LogoutState>(
      listener: (context, state) {
        if (state is LogoutLoading) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (_) =>
                const Center(child: SpinKitFadingCircle(color: lightGreen)),
          );
        } else if (state is LogoutSuccess) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (context) {
                return LoginPage();
              },
            ),
          );
        } else if (state is LogoutFailure) {
          Navigator.of(context).pop();
          showSnackBar(context, state.errorMessage);
          Navigator.of(context).pop();
        }
      },
      child: ListTile(
        leading: Icon(
          FontAwesomeIcons.arrowRightFromBracket,
          color: Colors.white,
          size: 20,
        ),
        title: Text(
          'Logout',
          style: Styles.styleRegular16.copyWith(color: Colors.white),
        ),
        onTap: () {
          showDialog(
            context: context,
            builder: (context) => CustomConfirmDialog(
              title: 'Log Out',
              content: 'Are you sure you want to log out?',
              icon: FontAwesomeIcons.arrowRightFromBracket,
              onConfirm: () {
                context.read<LogoutCubit>().postLogout();
              },
              confirmText: 'Log Out',
              cancelText: 'Cancel',
              sizeIcon: 35,
            ),
          );
        },
      ),
    );
  }
}
