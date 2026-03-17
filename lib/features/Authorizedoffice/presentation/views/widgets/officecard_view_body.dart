// features/Authorizedoffice/presentation/views/widgets/officecard_view_body.dart
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/core1/utils/styles.dart';
import 'package:property_management/features/office/presentation/views/office_details_page.dart';

class OfficecardViewBody extends StatelessWidget {
  final String imagePath;
  final String name;
  final String location;
  final String price;
  final int stars;
  final VoidCallback onRemove;
final int id;
  const OfficecardViewBody({
    super.key,
    required this.imagePath,
    required this.name,
    required this.location,
    required this.price,
    required this.stars,
    required this.onRemove, required this.id,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return OfficeDetailsPage(id: id); 
        },));
      },
      child: Container(
        decoration: BoxDecoration(
          color: appTheme.green255.withOpacity(0.9),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30.h),
          ),
        ),
        child: Stack(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 50.h,
                        backgroundColor: appTheme.whiteCustom,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(50.h),
                          child: Image.network(
                            imagePath,
                            width: 100.h,
                            height: 100.h,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                Container(
                                  color: appTheme.greyCustom,
                                  child: Icon(
                                    Icons.broken_image,
                                    color: appTheme.whiteCustom,
                                    size: 50.h,
                                  ),
                                ),
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) return child;
                              return Center(
                                child: SizedBox(
                                  width: 30.h,
                                  height: 30.h,
                                  child: SpinKitFadingCircle(
                                    color: lightGreen,
                                    itemSize:
                                        loadingProgress.expectedTotalBytes != null
                                        ? loadingProgress.cumulativeBytesLoaded /
                                              loadingProgress.expectedTotalBytes!
                                        : null,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      SizedBox(width: 16.h),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 15.h),
                            Text(
                              name,
                              style: TextStyleHelper.instance.title20Bold,
                            ),
                            SizedBox(height: 12.h),
                            RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: "Location: ",
                                    style: TextStyleHelper.instance.title16
                                        .copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: appTheme.whiteCustom,
                                        ),
                                  ),
                                  TextSpan(
                                    text: location,
                                    style: TextStyleHelper.instance.title16
                                        .copyWith(
                                          color: appTheme.whiteCustom,
                                          fontWeight: FontWeight.bold,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16.h),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(width: 20.h),
                      ...List.generate(
                        stars,
                        (index) =>
                            Icon(FontAwesomeIcons.solidStar, color: yellow, size: 20),
                      ),
                      ...List.generate(
                        5 - stars,
                        (index) => Icon(
                          FontAwesomeIcons.star,
                          color: yellow,
                          size: 20,
                        ),
                      ),
                      Spacer(),
                      Text(
                        price,
                        style: TextStyleHelper.instance.title18BoldPoppins
                            .copyWith(color: appTheme.whiteCustom),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Positioned(
              right: 0,
              top: 0,
              child: GestureDetector(
                onTap: onRemove,
                child: Container(
                  decoration: BoxDecoration(
                    color: red,
                    borderRadius: BorderRadius.circular(8.h),
                  ),
                  padding: EdgeInsets.all(4.h),
                  child: Icon(FontAwesomeIcons.xmark, color: appTheme.whiteCustom, size: 20),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
