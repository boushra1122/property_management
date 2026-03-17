// features/guide/presentation/views/widgets/addguide_view_body.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/guide/presentation/manager/cubit/guide_cubit.dart';

class AddguideViewBody extends StatelessWidget {
  const AddguideViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.read<GuideCubit>().fetchNextPage();
      },
      child: Padding(
        padding: EdgeInsets.all(5.h),
        child: Text(
          'Load More...',
          style: Styles.styleMedium20.copyWith(color: lightGreen),
        ),
      ),
    );
  }
}
