// features/auth/Editprofile&setting/presentation/views/widgets/changeemailorpassword_view_body.dart

import 'package:flutter/material.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/features/auth/changeemail/presentation/views/changeemail_view.dart';
import 'package:property_management/features/auth/changepassword/presentation/views/changepassword_view.dart';

class ChangeemailorpasswordViewBody extends StatelessWidget {
  const ChangeemailorpasswordViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
      child: Wrap(
        children: [
          const Text(
            "Do you want to change your ",
            style: TextStyle(fontSize: 10, color: Colors.black),
          ),
          GestureDetector(
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => ChangeemailView()),
              );
            },
            child: Text(
              "Email",
              style: TextStyle(
                fontSize: 10,
                color: appTheme.redCustom,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
          const Text(
            " or your ",
            style: TextStyle(fontSize: 10, color: Colors.black),
          ),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ChangepasswordView()),
              );
            },
            child: Text(
              "Password",
              style: TextStyle(
                fontSize: 10,
                color: appTheme.redCustom,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
          const Text("?", style: TextStyle(fontSize: 10, color: Colors.black)),
        ],
      ),
    );
  }
}
