// features/favourite/presentation/views/widgets/propertycard_view_body.dart
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/core1/utils/styles.dart';

class PropertycardViewBody extends StatelessWidget {
  final String name;
  final String office;
  final String price;
  final String imageUrl;
  final bool isLiked;
  final VoidCallback onLikeToggle;

  const PropertycardViewBody({
    super.key,
    required this.name,
    required this.office,
    required this.price,
    required this.imageUrl,
    required this.isLiked,
    required this.onLikeToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 20.h, vertical: 20.h),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25.h)),
      elevation: 7,
      shadowColor: shadowColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(25.h)),
            child: Image.network(
              imageUrl,
              height: 190.h,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                height: 190.h,
                width: double.infinity,
                color: appTheme.greyCustom,
                child: Icon(
                  Icons.broken_image,
                  color: appTheme.whiteCustom,
                  size: 50.h,
                ),
              ),
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(
                  height: 190.h,
                  width: double.infinity,
                  alignment: Alignment.center,
                  child: SizedBox(
                    width: 30.h,
                    height: 30.h,
                    child:  SpinKitFadingCircle(color: lightGreen,
                      itemSize: loadingProgress.expectedTotalBytes != null
                          ? loadingProgress.cumulativeBytesLoaded /
                                loadingProgress.expectedTotalBytes!
                          : null,
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.all(5.h),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: TextStyleHelper.instance.title18BoldPoppins
                            .copyWith(color: appTheme.colorFF4D6A),
                      ),
                      Text(
                        office,
                        style: TextStyleHelper.instance.title16.copyWith(
                          color: appTheme.blackCustom,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      price,
                      style: TextStyleHelper.instance.title18BoldPoppins
                          .copyWith(color: appTheme.colorFF4D6A),
                    ),
                    IconButton(
                      onPressed: onLikeToggle,
                      icon: Icon(
                        isLiked
                            ? FontAwesomeIcons.solidHeart
                            : FontAwesomeIcons.heart,
                        color: red,
                        size: 28,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
