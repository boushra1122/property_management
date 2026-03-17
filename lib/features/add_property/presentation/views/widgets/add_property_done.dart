import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core1/utils/size_utils.dart';

class AddPropertyDone extends StatefulWidget {
  const AddPropertyDone({super.key, required this.des, this.isEdit = false});

  final String des;
  final bool isEdit;

  @override
  State<AddPropertyDone> createState() => _AddPropertyDoneState();
}

class _AddPropertyDoneState extends State<AddPropertyDone> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 7), () {
      if (mounted) {
        if (widget.isEdit) {
          Navigator.pop(context, true);
        } else {
          Navigator.pop(context);
          Navigator.pop(context, true);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 50.h),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                backgroundColor: lightGreen,
                radius: 55.h,
                child: Icon(
                  FontAwesomeIcons.checkDouble,
                  size: 60.h,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 20.h),
              Text('Successful', style: Styles.styleBold24),
              SizedBox(height: 16.h),
              Text(
                widget.des,
                style: Styles.styleSemiBold20,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
