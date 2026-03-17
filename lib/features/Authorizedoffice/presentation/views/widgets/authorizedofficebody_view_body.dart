// features/Authorizedoffice/presentation/views/widgets/authorizedofficebody_view_body.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/Authorizedoffice/data/models/fetchfollowoffice.dart';
import 'package:property_management/features/Authorizedoffice/data/models/follow_request_model.dart';
import 'package:property_management/features/Authorizedoffice/presentation/manager/follow/follow_cubit.dart';
import 'package:property_management/features/Authorizedoffice/presentation/views/widgets/officecard_view_body.dart';

class AuthorizedofficebodyViewBody extends StatefulWidget {
  final List<Offices> offices;

  const AuthorizedofficebodyViewBody({super.key, required this.offices});

  @override
  State<AuthorizedofficebodyViewBody> createState() =>
      _AuthorizedofficebodyViewBodyState();
}

class _AuthorizedofficebodyViewBodyState
    extends State<AuthorizedofficebodyViewBody> {
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();
  late List<Offices> _offices;

  @override
  void initState() {
    super.initState();
    _offices = List.from(widget.offices);
  }

  void removeItemWithAnimation(int index) {
    final removedItem = _offices[index];

    _listKey.currentState?.removeItem(
      index,
      (context, animation) => SizeTransition(
        sizeFactor: animation,
        child: Padding(
          padding: EdgeInsets.only(bottom: 16.h),
          child: OfficecardViewBody(
            id: removedItem.id!,
            imagePath: removedItem.image ?? "",
            name: removedItem.name ?? "",
            location: removedItem.city?.name ?? "",
            price: "${removedItem.rate ?? 0}",
            stars: removedItem.rate != null
                ? removedItem.rate!.round().toInt()
                : 0,
            onRemove: () {},
          ),
        ),
      ),
      duration: const Duration(milliseconds: 400),
    );

    Future.delayed(const Duration(milliseconds: 400), () {
      if (!mounted) return;

      setState(() {
        _offices.removeAt(index);
      });

      final model = FollowRequestModel(officeId: removedItem.id ?? 0);
      context.read<FollowCubit>().deleteFollow(model);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_offices.isEmpty) {
      return SliverToBoxAdapter(
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(32.h),
            child: Text(
              "No followed offices available",
              style: Styles.styleSemiBold16.copyWith(color: red),
            ),
          ),
        ),
      );
    }

    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.all(16.h),
        child: AnimatedList(
          key: _listKey,
          initialItemCount: _offices.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index, animation) {
            final office = _offices[index];
            return SizeTransition(
              sizeFactor: animation,
              child: Padding(
                padding: EdgeInsets.only(bottom: 16.h),
                child: OfficecardViewBody(id: office.id!,
                  imagePath: office.image ?? "",
                  name: office.name ?? "",
                  location: office.city?.name ?? "",
                  price: "${office.rate ?? 0}",
                  stars: office.rate != null ? office.rate!.round().toInt() : 0,

                  onRemove: () => removeItemWithAnimation(index),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
