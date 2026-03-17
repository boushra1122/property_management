// features/auth/Editprofile&setting/presentation/views/widgets/dropdowngender_view_body.dart
import 'package:flutter/material.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/core1/utils/styles.dart';

class DropdowngenderViewBody extends StatefulWidget {
  final String value;
  final Function(String) onSelected;

  const DropdowngenderViewBody({
    super.key,
    required this.value,
    required this.onSelected,
    required Function() function,
  });

  @override
  State<DropdowngenderViewBody> createState() => _DropdowngenderViewBodyState();
}

class _DropdowngenderViewBodyState extends State<DropdowngenderViewBody> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showGenderDropdown(context, widget.value, widget.onSelected);
      },
      child: Container(
        height: 40.h,
        decoration: BoxDecoration(
          border: Border.all(color: appTheme.green133),
          borderRadius: BorderRadius.circular(10.h),
        ),
        padding: EdgeInsets.symmetric(horizontal: 12.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              widget.value,
              style: TextStyleHelper.instance.body12.copyWith(
                height: 1.25,
                fontWeight: FontWeight.w500,
              ),
            ),

            Padding(
              padding: EdgeInsets.only(right: 8.h),
              child: Icon(
                Icons.arrow_drop_down_circle,
                size: 20.h,
                color: appTheme.green133,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void showGenderDropdown(
  BuildContext context,
  String selectedGender,
  Function(String) onSelected,
) {
  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
    ),
    builder: (context) {
      return Container(
        // ignore: sort_child_properties_last
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16.h),
              decoration: BoxDecoration(
                color: appTheme.green133, // نفس لون الخلفية في الصورة
                borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(50),
                ),
              ),
              child: Center(
                child: Text(
                  'What is Your gender identity?',
                  style: TextStyle(
                    color: appTheme.whiteCustom,
                    fontWeight: FontWeight.bold,
                    fontSize: 16.h,
                  ),
                ),
              ),
            ),
            SizedBox(height: 20.h),

            // BOY
            ListTile(
              leading: Icon(Icons.boy, size: 28, color: appTheme.green133),
              title: const Text(
                'Male',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              trailing: selectedGender == 'Male'
                  ? Icon(Icons.check_box, color: appTheme.colorFF4C5B)
                  : const Icon(Icons.check_box_outline_blank),
              onTap: () {
                onSelected('Male');
                Navigator.pop(context);
              },
            ),

            // GIRL
            ListTile(
              leading: Icon(Icons.girl, size: 28.h, color: appTheme.green133),
              title: const Text(
                'Female',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              trailing: selectedGender == 'Female'
                  ? Icon(Icons.check_box, color: appTheme.colorFF4C5B)
                  : const Icon(Icons.check_box_outline_blank),
              onTap: () {
                onSelected('Female');
                Navigator.pop(context);
              },
            ),
          ],
        ),
        decoration: BoxDecoration(
          color: appTheme.whiteCustom, // الخلفية العلوية مثل الموجودة في الصورة
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
      );
    },
  );
}
