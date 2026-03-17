import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/widgets/header_section.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/add_property/presentation/manager/property_type/property_type_cubit.dart';
import 'package:property_management/features/property/presentation/manager/property/property_cubit.dart';
import 'package:property_management/features/property/presentation/views/widgets/top_bar_section.dart';

class PropertyPage extends StatefulWidget {
  const PropertyPage({super.key, this.initialTabIndex = 0});
  final int initialTabIndex;

  @override
  State<PropertyPage> createState() => _PropertyPageState();
}

class _PropertyPageState extends State<PropertyPage> {
  @override
  void initState() {
    super.initState();
    final propertyTypeCubit = context.read<PropertyTypeCubit>();
    propertyTypeCubit.getPropertyType();
    final propertyCubit = context.read<PropertyCubit>();
    propertyCubit.getProperties();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(55.h),
        child: HeaderSection(
          title: 'Properties',
          height: 55.h,
          topPadding: 5.h,
          titleSize: 20.h,
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 20.h),
              child: BlocBuilder<PropertyTypeCubit, PropertyTypeState>(
                builder: (context, state) {
                  if (state is PropertyTypeLoading) {
                    return const Center(
                      child: SpinKitFadingCircle(color: lightGreen),
                    );
                  } else if (state is PropertyTypeFailure) {
                    return Center(child: Text(state.errorMessage));
                  } else if (state is PropertyTypeSuccess) {
                    final propertyTypes = state.propertyType
                        .expand((list) => list)
                        .toList();
                    return TopBarSection(
                      propertyTypes: propertyTypes,
                      initialIndex: widget.initialTabIndex,
                    );
                  }
                  return SizedBox();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
