import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/home/presentation/views/widgets/buttons_home.dart';
import 'package:property_management/features/office/presentation/views/office_page.dart';
import 'package:property_management/features/property/presentation/views/property_page.dart';

class ButtonsHomeSection extends StatelessWidget {
  const ButtonsHomeSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          bottom: 0,
          child: Image.asset(
            'assets/image/122.png',
            height: MediaQuery.sizeOf(context).height * 0.35,
          ),
        ),
        Container(
          height: MediaQuery.sizeOf(context).height * 0.165,
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: kListColor4).withOpacity(0.3),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 30.h, horizontal: 30.h),
          child: Row(
            children: [
              Expanded(
                child: ButtonsHome(
                  title: 'Properties',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => PropertyPage()),
                    );
                  },
                ),
              ),
              SizedBox(width: 20.h),
              Expanded(
                child: ButtonsHome(
                  title: 'Offices',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => OfficePage()),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
