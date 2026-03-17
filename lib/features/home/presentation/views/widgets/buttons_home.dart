import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';

class ButtonsHome extends StatelessWidget {
  const ButtonsHome({super.key, required this.title, required this.onTap});
  final String title;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: MediaQuery.sizeOf(context).height * 0.09,
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: kListColor3),
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: darkGreen,width: 2),
        ),
        child: Center(
          child: Text(
            title,
            style:Styles.styleBold22.copyWith(color: Colors.white,shadows: [Shadow(
              color: darkGreen,blurRadius: 20
            )])
          ),
        ),
      ),
    );
  }
}
