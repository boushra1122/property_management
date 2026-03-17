// features/guide/presentation/views/widgets/guide_view_body.dart
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:lottie/lottie.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/widgets/header_section.dart';
import 'package:property_management/core/widgets/show_message.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/guide/presentation/manager/cubit/guide_cubit.dart';
import 'package:property_management/features/guide/presentation/views/widgets/addguide_view_body.dart';
import 'package:property_management/features/guide/presentation/views/widgets/guideheader_view_body.dart';
import 'package:property_management/features/guide/presentation/views/widgets/searchitem_view_body.dart';

class GuideViewBody extends StatefulWidget {
  const GuideViewBody({super.key});

  @override
  State<GuideViewBody> createState() => _GuideViewBodyState();
}

class _GuideViewBodyState extends State<GuideViewBody> {
  final TextEditingController searchController = TextEditingController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    context.read<GuideCubit>().fetchCities(page: 1);
  }

  @override
  void dispose() {
    searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      if (query.isEmpty) {
        context.read<GuideCubit>().fetchCities(page: 1);
      } else {
        context.read<GuideCubit>().searchCities(query: query);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<GuideCubit, GuideState>(
      listener: (context, state) {
        if (state is GuideFailure) {
          showSnackBar(context, state.errMessage);
        }
      },
      builder: (context, state) {
        final cubit = context.read<GuideCubit>();
        final cities = cubit.cities;

        if (state is GuideLoading && cities.isEmpty) {
          return Scaffold(
            backgroundColor: Colors.white,
            body: Center(
              child: Lottie.asset(
                'assets/animation/gradient loader 02.json',
                width: 200,
                height: 200,
                fit: BoxFit.fill,
              ),
            ),
          );
        }
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: PreferredSize(
            preferredSize: Size.fromHeight(
              MediaQuery.sizeOf(context).height * 0.08,
            ),
            child: HeaderSection(
              title: 'Guide',
              height: MediaQuery.sizeOf(context).height * 0.08,
              topPadding: 10.h,
            ),
          ),
          body: Padding(
            padding: EdgeInsets.only(left: 20.h, top: 20.h, right: 20.h),
            child: Column(
              children: [
                GuideheaderViewBody(
                  controller: searchController,
                  onChanged: _onSearchChanged,
                ),
                SizedBox(height: 8.h),
                if (state is GuideLoading)
                  const LinearProgressIndicator(color: lightGreen),
                Expanded(
                  child: Column(
                    children: [
                      Expanded(
                        child: SearchitemViewBody(filteredPlaces: cities),
                      ),
                      state is GuideLoading
                          ? const SpinKitFadingCircle(color: lightGreen)
                          : const AddguideViewBody(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
