import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/features/home/data/models/properties_reels_model.dart';
import 'package:property_management/features/home/presentation/manager/home/home_cubit.dart';
import 'package:property_management/features/home/presentation/views/widgets/video_list_view_home_section.dart';

class HorizontalVideoPropertyList extends StatefulWidget {
  final ScrollController scrollController;

  const HorizontalVideoPropertyList({
    super.key,
    required this.scrollController,
  });

  @override
  State<HorizontalVideoPropertyList> createState() =>
      _HorizontalVideoPropertyListState();
}

class _HorizontalVideoPropertyListState
    extends State<HorizontalVideoPropertyList> {
  @override
  void initState() {
    super.initState();
    widget.scrollController.addListener(() {
      context.read<HomeCubit>().handleScroll(widget.scrollController);
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        List<PropertiesReelsModel> reels = [];
        bool isLoadingMore = false;
        if (state is PropertyReelsLoading) {
          return SizedBox(
            height: MediaQuery.of(context).size.height * 0.3,
            child: const Center(child: SpinKitFadingCircle(color: lightGreen)),
          );
        } else if (state is PropertyReelsSuccess) {
          reels = state.properties;
        } else if (state is PropertyReelsLoadingMore) {
          reels = state.currentProperties;
          isLoadingMore = true;
        } else if (state is PropertyReelsFailure) {
          return SizedBox(
            height: MediaQuery.of(context).size.height * 0.3,
            child: Center(
              child: Text(
                'Failed to load videos!',
                style: Styles.styleSemiBold18.copyWith(color: red),
              ),
            ),
          );
        }
        if (reels.isEmpty) {
          return SizedBox(
            height: MediaQuery.of(context).size.height * 0.3,
            child: Center(
              child: Text('No videos available!', style: Styles.styleMedium16),
            ),
          );
        }
        return VideoListViewHomeSection(
          widget: widget,
          reels: reels,
          isLoadingMore: isLoadingMore,
        );
      },
    );
  }

  @override
  void dispose() {
    widget.scrollController.removeListener(() {});
    super.dispose();
  }
}
