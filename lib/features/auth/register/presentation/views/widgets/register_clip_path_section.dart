import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/features/auth/register/presentation/views/widgets/pick_image.dart';

class RegisterClipPathSection extends StatelessWidget {
  final ValueChanged<String?> onImageSelected;

  const RegisterClipPathSection({super.key, required this.onImageSelected});

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    return Center(
      child: Column(
        children: [
          SizedBox(height: h * 0.03),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              'Register Now',
              style: Styles.styleBold24.copyWith(
                color: Colors.white,
                shadows: [Shadow(color: darkGreen, blurRadius: 30)],
              ),
            ),
          ),
          SizedBox(height: h * 0.02),
          PickImage(onImageSelected: onImageSelected),
        ],
      ),
    );
  }
}
