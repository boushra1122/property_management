import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core1/utils/size_utils.dart';

class FloatingActionButtonMap extends StatelessWidget {
  const FloatingActionButtonMap({super.key, this.onPressed});
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 20.h),
      child: FloatingActionButton(
        shape: const CircleBorder(),
        backgroundColor: lightGreen,
        foregroundColor: Colors.white,
        onPressed: onPressed,
        child: Icon(Icons.my_location, size: 30.h),
      ),
    );
  }
}
