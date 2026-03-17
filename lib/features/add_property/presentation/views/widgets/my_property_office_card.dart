import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core/widgets/network_image_widget.dart';
import 'package:property_management/core/widgets/rounded_clipper.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/office/data/model/office_model.dart';
import 'package:property_management/features/office/presentation/views/widgets/star_rating.dart';

class MyPropertyOfficeCard extends StatelessWidget {
  final OfficeModel office;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isDisabled;

  const MyPropertyOfficeCard({
    super.key,
    required this.office,
    required this.isSelected,
    this.isDisabled = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 20.h),
      child: GestureDetector(
        onTap: isDisabled ? null : onTap,
        child: Stack(
          children: [
            ClipPath(
              clipper: RoundedClipper(),
              child: Container(
                padding: EdgeInsets.all(16.h),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    colors: isDisabled ? kListColor4 : kListColor3,
                  ),
                ),
                child: Align(
                  alignment: Alignment.bottomRight,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        isDisabled ? '    ${office.name}' : office.name,
                        style: Styles.styleBold16,
                      ),
                      Text(
                        '${office.city.state} - ${office.city.name}',
                        style: Styles.styleRegular14,
                      ),
                      SizedBox(height: 8.h),
                      StarRating(rating: office.rate),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              top: 10.h,
              right: 0.h,
              child: CircleAvatar(
                radius: 40.h,
                backgroundColor: Colors.white,
                child: ClipOval(
                  child: NetworkImageWidget(
                    height: 80.h,
                    width: 80.h,
                    imageurl: office.image,
                  ),
                ),
              ),
            ),
            isDisabled
                ? Positioned(
                    top: 5.h,
                    left: 5.h,
                    child: Container(
                      decoration: const BoxDecoration(
                        color: darkGreen,
                        shape: BoxShape.circle,
                      ),
                      padding: EdgeInsets.all(3.h),
                      child: Icon(Icons.lock, color: Colors.white, size: 22.h),
                    ),
                  )
                : (isSelected
                      ? Positioned(
                          top: 5.h,
                          left: 5.h,
                          child: Container(
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            padding: EdgeInsets.all(2.h),
                            child: Icon(
                              FontAwesomeIcons.check,
                              color: lightGreen,
                              size: 25.h,
                            ),
                          ),
                        )
                      : const SizedBox()),
          ],
        ),
      ),
    );
  }
}
