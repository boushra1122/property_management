import 'package:flutter/material.dart';
import 'package:property_management/core/utils/styles.dart';

class MyInfoSection extends StatelessWidget {
  const MyInfoSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 16, top: 25),
      height: MediaQuery.sizeOf(context).height * 0.25,
      decoration: ShapeDecoration(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        image: const DecorationImage(
          fit: BoxFit.fill,
          image: AssetImage('assets/image/card_background.png'),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 45,
            backgroundImage: AssetImage('assets/image/default_photo.png'),
          ),
          SizedBox(height: 15),
          Text(
            'Seedra Helal',
            style: Styles.styleBold16.copyWith(color: Colors.white),
          ),
          Text(
            maxLines: 2,
            'seedrahelal66@gmail.com',
            style: Styles.styleRegular16.copyWith(color: Colors.white),
          ),
        ],
      ),
    );
  }
}
