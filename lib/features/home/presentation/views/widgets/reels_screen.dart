import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/features/home/data/models/properties_reels_model.dart';
import 'package:property_management/features/home/presentation/manager/home/home_cubit.dart';
import 'package:property_management/features/home/presentation/views/widgets/reel_item.dart';

class ReelsScreen extends StatefulWidget {
  final List<PropertiesReelsModel> reels;
  final int initialIndex;

  const ReelsScreen({
    super.key,
    required this.reels,
    required this.initialIndex,
  });

  @override
  State<ReelsScreen> createState() => _ReelsScreenState();
}

class _ReelsScreenState extends State<ReelsScreen> {
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: widget.initialIndex);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          final reels = (state is PropertyReelsSuccess)
              ? state.properties
              : widget.reels;
          return PageView.builder(
            controller: _pageController,
            scrollDirection: Axis.vertical,
            itemCount: reels.length,
            onPageChanged: (index) {
              if (index == reels.length - 1) {
                context.read<HomeCubit>().getMorePropertiesReels();
              }
            },
            itemBuilder: (context, index) {
              return ReelItem(reel: reels[index]);
            },
          );
        },
      ),
    );
  }
}
