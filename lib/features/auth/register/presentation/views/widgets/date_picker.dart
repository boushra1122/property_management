import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/features/auth/register/presentation/manager/date/date_cubit.dart';

class DatePicker extends StatelessWidget {
  const DatePicker({super.key});

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;
    return BlocBuilder<DateCubit, DateState>(
      builder: (context, state) {
        return CupertinoButton(
          padding: EdgeInsets.symmetric(
            horizontal: w * 0.04,
            vertical: h * 0.015,
          ),
          child: Text(
            state.date == null
                ? 'Select your birth date :'
                : 'Your birth date: ${state.date}',
            style: Styles.styleBold17.copyWith(color: lightGreen),
          ),
          onPressed: () {
            DateTime selectedDate = DateTime(2000, 1, 1);
            showCupertinoModalPopup(
              context: context,
              builder: (_) => Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  height: h * 0.36,
                  padding: EdgeInsets.symmetric(horizontal: w * 0.05),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(colors: kListColor3),
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(50),
                    ),
                  ),
                  child: Column(
                    children: [
                      Expanded(
                        child: CupertinoDatePicker(
                          mode: CupertinoDatePickerMode.date,
                          initialDateTime: selectedDate,
                          backgroundColor: Colors.transparent,
                          use24hFormat: true,
                          onDateTimeChanged: (DateTime newDate) {
                            selectedDate = newDate;
                          },
                        ),
                      ),
                      SizedBox(height: h * 0.01),
                      CupertinoButton(
                        child: Text('Done', style: Styles.styleBold20),
                        onPressed: () {
                          final formatted = DateFormat(
                            'yyyy-MM-dd',
                          ).format(selectedDate);
                          context.read<DateCubit>().selectDate(formatted);
                          Navigator.of(context).pop();
                        },
                      ),
                      SizedBox(height: h * 0.015),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
