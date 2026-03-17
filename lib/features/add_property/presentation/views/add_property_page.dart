import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/add_property/presentation/manager/property_type/property_type_cubit.dart';
import 'package:property_management/features/add_property/presentation/views/widgets/add_property_grid_view_section.dart';

class AddPropertyPage extends StatelessWidget {
  const AddPropertyPage({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PropertyTypeCubit>().getPropertyType();
    });
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: kListColor3,
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        image: DecorationImage(
          fit: BoxFit.fill,
          image: AssetImage('assets/image/card_background2.png'),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 20.h),
            child: Text(
              'Add your Property ',
              style: Styles.styleBold22.copyWith(color: Colors.white),
            ),
          ),
          BlocBuilder<PropertyTypeCubit, PropertyTypeState>(
            builder: (context, state) {
              if (state is PropertyTypeLoading) {
                return Expanded(
                  child: Center(
                    child: SpinKitFadingCircle(color: Colors.white, size: 60.h),
                  ),
                );
              } else if (state is PropertyTypeFailure) {
                return Center(child: Text(state.errorMessage));
              } else if (state is PropertyTypeSuccess) {
                final flatList = state.propertyType.expand((e) => e).toList();
                final propertyTypes = flatList;
                return AddPropertyGridViewSection(propertyTypes: propertyTypes);
              }
              return const SizedBox();
            },
          ),
        ],
      ),
    );
  }
}
