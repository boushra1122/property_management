import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/property/data/models/property_filter_options.dart';
import 'package:property_management/features/property/presentation/views/widgets/property_filter_bottom_sheet.dart';

class PropertyIconsFilterSection extends StatelessWidget {
  const PropertyIconsFilterSection({
    super.key,
    required this.latestActive,
    required this.oldestActive,
    required this.onTapLatest,
    required this.onTapOldest,
    required this.currentTypeId,
    required this.onApplyFilter,
  });

  final bool latestActive;
  final bool oldestActive;
  final VoidCallback onTapLatest;
  final VoidCallback onTapOldest;
  final Function(PropertyFilterOptions) onApplyFilter;
  final int currentTypeId;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 10.h, left: 20.h),
      child: Row(
        children: [
          IconButton(
            onPressed: () {
              showModalBottomSheet(
                backgroundColor: Colors.white,
                context: context,
                isScrollControlled: true,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                ),
                builder: (context) {
                  final screenHeight = MediaQuery.of(context).size.height;
                  return Padding(
                    padding: EdgeInsets.only(
                      bottom: MediaQuery.of(context).viewInsets.bottom,
                    ),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        maxHeight: screenHeight * 0.535,
                        minHeight: screenHeight * 0.5,
                      ),
                      child: PropertyFilterBottomSheet(
                        onApplyFilter: onApplyFilter,
                        currentTypeId: currentTypeId,
                      ),
                    ),
                  );
                },
              );
            },
            icon: Icon(FontAwesomeIcons.filter, color: lightGreen),
          ),
          SizedBox(width: 25.h),
          Text('oldest', style: Styles.styleRegular14),
          IconButton(
            onPressed: onTapOldest,
            icon: Stack(
              children: [
                Icon(
                  FontAwesomeIcons.arrowUp,
                  color: oldestActive ? yellow : shadowColor,
                  size: 20.h,
                ),
                Positioned(
                  left: 10,
                  top: 9,
                  child: Icon(
                    FontAwesomeIcons.arrowDown,
                    color: shadowColor,
                    size: 12.h,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 20.h),
          Text('latest', style: Styles.styleRegular14),
          IconButton(
            onPressed: onTapLatest,
            icon: Stack(
              children: [
                Positioned(
                  right: 10,
                  bottom: 9,
                  child: Icon(
                    FontAwesomeIcons.arrowUp,
                    color: shadowColor,
                    size: 12.h,
                  ),
                ),
                Icon(
                  FontAwesomeIcons.arrowDown,
                  color: latestActive ? yellow : shadowColor,
                  size: 20.h,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
