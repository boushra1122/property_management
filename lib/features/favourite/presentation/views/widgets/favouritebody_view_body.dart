// features/favourite/presentation/views/widgets/favouritebody_view_body.dart
// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/favourite/data/models/favorite_request_model.dart';
import 'package:property_management/features/favourite/data/models/fetchfavouriteproperty.dart';
import 'package:property_management/features/favourite/presentation/manager/favorite/favorite_cubit.dart';
import 'package:property_management/features/favourite/presentation/views/widgets/propertycard_view_body.dart';
import 'package:property_management/features/property/presentation/views/property_details_page.dart';

class FavouritebodyViewBody extends StatefulWidget {
  final List<PropertyOffices> properties;

  const FavouritebodyViewBody({super.key, required this.properties});

  @override
  State<FavouritebodyViewBody> createState() => _FavouritebodyViewBodyState();
}

class _FavouritebodyViewBodyState extends State<FavouritebodyViewBody> {
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();
  late List<PropertyOffices> _properties;

  @override
  void initState() {
    super.initState();
    _properties = List.from(widget.properties);
  }

  void _removeItemWithAnimation(int index) {
    final removedItem = _properties[index];

    _listKey.currentState?.removeItem(
      index,
      (context, animation) => SizeTransition(
        sizeFactor: animation,
        child: Padding(
          padding: EdgeInsets.only(bottom: 16.h),
          child: PropertycardViewBody(
            name: removedItem.property!.propertyType!.name ?? "",
            office: removedItem.office!.name ?? removedItem.office?.name ?? "",
            price: "${removedItem.price ?? 0}",
            imageUrl: removedItem.property!.images![0].image ?? "",
            isLiked: false,
            onLikeToggle: () {},
          ),
        ),
      ),
      duration: const Duration(milliseconds: 400),
    );

    Future.delayed(const Duration(milliseconds: 400), () {
      if (!mounted) return;

      setState(() {
        _properties.removeAt(index);
      });

      final req = FavoriteRequestModel(propertyOfficeId: removedItem.id ?? 0);
      print(".....................................$req");
      context.read<FavoriteCubit>().deleteFavorite(req);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_properties.isEmpty) {
      return Center(
        child: Padding(
          padding: EdgeInsets.all(32.h),
          child: Text(
            "There is no Favourite property",
            style: TextStyle(fontSize: 16.h),
          ),
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.all(16.h),
      child: AnimatedList(
        key: _listKey,
        initialItemCount: _properties.length,
        shrinkWrap: false,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index, animation) {
          final property = _properties[index];
          return SizeTransition(
            sizeFactor: animation,
            child: Padding(
              padding: EdgeInsets.only(bottom: 16.h),
              child: InkWell(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) {
                    return PropertyDetailsPage(id: property.id!);
                  },));
                },
                child: PropertycardViewBody(
                  name: property.property!.propertyType!.name ?? "",
                  office: property.office!.name ?? property.office?.name ?? "",
                  price: "${property.price ?? 0}",
                  imageUrl: property.property!.images![0].image ?? "",
                  isLiked: true,
                  onLikeToggle: () => _removeItemWithAnimation(index),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
