// features/user/Editprofile&setting/presentation/views/widgets/dropdownbirthdate_view_body.dart
import 'package:flutter/material.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/core1/utils/styles.dart';

class DropdownbirthdateViewBody extends StatefulWidget {
  final String value;
  final Function(String) onSelected;

  const DropdownbirthdateViewBody({
    super.key,
    required this.value,
    required this.onSelected,
  });
  @override
  State<DropdownbirthdateViewBody> createState() =>
      _DropdownbirthdateViewBodyState();
}

class _DropdownbirthdateViewBodyState extends State<DropdownbirthdateViewBody> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showBirthDate(
          context,
          widget.value,
          widget.onSelected,
        ); // مرر context عند الاستدعاء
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

void showBirthDate(
  BuildContext context,
  String selectedBirthDate,
  Function(String) onSelected,
) {
  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
    ),
    builder: (context) {
      return Container(
        height: 250, // ارتفاع مناسب للصندوق السفلي
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: Center(
          child: ElevatedButton(
            child: Text("Choose Your BirthDate"),
            onPressed: () async {
              DateTime? picked = await showDatePicker(
                context: context,
                initialDate: DateTime.now(),
                firstDate: DateTime(1850, 1, 1),
                lastDate: DateTime(2026, 12, 31),
                initialDatePickerMode: DatePickerMode.year,
              );

              if (picked != null) {
                // تحويل التاريخ المختار إلى نص (مثلا yyyy-MM-dd)
                String formattedDate =
                    "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";

                // تمرير التاريخ المختار إلى الـ callback
                onSelected(formattedDate);

                // إغلاق صندوق الأسفل
                Navigator.of(context).pop();
              }
            },
          ),
        ),
      );
    },
  );
}
