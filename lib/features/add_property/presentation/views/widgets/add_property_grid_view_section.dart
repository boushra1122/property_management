import 'package:flutter/material.dart';
import 'package:property_management/cache/cache_healper.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core/widgets/show_message_to_login.dart';
import 'package:property_management/core1/api/end_points.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/add_property/data/model/property_type_model.dart';
import 'package:property_management/features/add_property/presentation/views/widgets/add_property_details.dart';

class AddPropertyGridViewSection extends StatelessWidget {
  const AddPropertyGridViewSection({super.key, required this.propertyTypes});

  final List<PropertyTypeModel> propertyTypes;
  @override
  Widget build(BuildContext context) {
    final token = CacheHelper.getString(key: ApiKey.accessToken);
    final isLoggedIn = token != null && token.isNotEmpty;
    return Expanded(
      child: Container(
        margin: EdgeInsets.only(left: 20.h, right: 20.h, bottom: 20.h),
        padding: EdgeInsets.all(5.h),
        decoration: BoxDecoration(
          shape: BoxShape.rectangle,
          border: Border.all(color: darkGreen, width: 2.2),
        ),
        child: Scrollbar(
          child: GridView.count(
            crossAxisCount: 3,
            mainAxisSpacing: 39.h,
            crossAxisSpacing: 10.h,
            children: propertyTypes.map((type) {
              return Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: isLoggedIn
                      ? () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => AddPropertyDetails(
                                propertyTypeId: type.id,
                                propertyTypeName: type.name,
                              ),
                            ),
                          );
                        }
                      : () {
                          showMessageToLogin(context);
                        },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          boxShadow: [BoxShadow(color: shadowColor!)],
                          shape: BoxShape.circle,
                          border: Border.all(color: darkGreen, width: 2.2),
                        ),
                        padding: EdgeInsets.all(16.h),
                        child: Center(
                          child: Icon(
                            propertyTypeIcons[type.name] ?? Icons.help_outline,
                            size: 30.h,
                            color: darkGreen,
                          ),
                        ),
                      ),
                      SizedBox(height: 5.h),
                      FittedBox(
                        child: Text(
                          type.name,
                          style: Styles.styleRegular14.copyWith(
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}
