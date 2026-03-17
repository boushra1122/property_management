import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/add_property/presentation/manager/property_type/property_type_cubit.dart';
import 'package:property_management/features/home/presentation/manager/home/home_cubit.dart';
import 'package:property_management/features/home/presentation/views/widgets/buttons_home_section.dart';
import 'package:property_management/features/home/presentation/views/widgets/horizontal_video_property_list.dart';
import 'package:property_management/features/home/presentation/views/widgets/list_view_home_offices_section.dart';
import 'package:property_management/features/home/presentation/views/widgets/list_view_home_property_type_section.dart';
import 'package:property_management/features/office/presentation/manager/office/office_cubit.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final cubit = context.read<OfficeCubit>();
      cubit.getMoreFollowedOffices();
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final cubit = context.read<PropertyTypeCubit>();
      cubit.getPropertyType();
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final cubit = context.read<HomeCubit>();
      cubit.getPropertiesReels();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<HomeCubit>();
    return SafeArea(
      child: RefreshIndicator(
        color: lightGreen,
        strokeWidth: 3.5,
        elevation: 10,
        backgroundColor: Colors.white,
        onRefresh: () async {
          context.read<HomeCubit>().getPropertiesReels(forceRefresh: true);
          context.read<OfficeCubit>().getMoreFollowedOffices(
            forceRefresh: true,
          );
        },
        child: SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ButtonsHomeSection(),
              Padding(
                padding: EdgeInsets.only(left: 20.h, top: 30.h),
                child: Text('Poperties Reels', style: Styles.styleSemiBold16),
              ),
              HorizontalVideoPropertyList(
                scrollController: cubit.scrollController,
              ),
              Padding(
                padding: EdgeInsets.only(left: 20.h, top: 30.h),
                child: Text('Poperties Types', style: Styles.styleSemiBold16),
              ),
              BlocBuilder<PropertyTypeCubit, PropertyTypeState>(
                builder: (context, state) {
                  if (state is PropertyTypeLoading) {
                    return SizedBox(
                      height: MediaQuery.of(context).size.height * 0.2,
                      child: const Center(
                        child: SpinKitFadingCircle(color: lightGreen),
                      ),
                    );
                  } else if (state is PropertyTypeSuccess) {
                    final data = state.propertyType;
                    return Material(
                      color: Colors.transparent,
                      child: ListViewHomePropertyTypeSection(types: data),
                    );
                  } else if (state is PropertyTypeFailure) {
                    return SizedBox(
                      height: MediaQuery.of(context).size.height * 0.2,
                      child: Center(
                        child: Text(
                          'Failed to load property type!',
                          style: Styles.styleSemiBold18.copyWith(color: red),
                        ),
                      ),
                    );
                  } else {
                    return const SizedBox();
                  }
                },
              ),
              Padding(
                padding: EdgeInsets.only(left: 20.h, top: 30.h),
                child: Text(
                  'Most Followed Offices',
                  style: Styles.styleSemiBold16,
                ),
              ),
              BlocBuilder<OfficeCubit, OfficeState>(
                builder: (context, state) {
                  if (state is OfficeLoading) {
                    return SizedBox(
                      height: MediaQuery.of(context).size.height * 0.18,
                      child: Center(
                        child: SpinKitFadingCircle(color: lightGreen),
                      ),
                    );
                  } else if (state is OfficeSuccess) {
                    final data = state.office;
                    return Material(
                      color: Colors.transparent,
                      child: ListViewHomeOfficesSection(data: data),
                    );
                  } else if (state is OfficeFailure) {
                    return SizedBox(
                      height: MediaQuery.of(context).size.height * 0.18,
                      child: Center(
                        child: Text(
                          'Failed to load offices!',
                          style: Styles.styleSemiBold18.copyWith(color: red),
                        ),
                      ),
                    );
                  } else {
                    return const SizedBox();
                  }
                },
              ),
              SizedBox(height: 50.h),
            ],
          ),
        ),
      ),
    );
  }
}
