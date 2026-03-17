// features/favourite/presentation/views/widgets/favourite_view_body.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core/widgets/show_message.dart';
import 'package:property_management/features/favourite/data/models/fetchfavouriteproperty.dart';
import 'package:property_management/features/favourite/presentation/manager/favorite/favorite_cubit.dart';
import 'package:property_management/features/favourite/presentation/views/widgets/favouritebody_view_body.dart';

class FavouriteViewBody extends StatefulWidget {
  const FavouriteViewBody({super.key});

  @override
  State<FavouriteViewBody> createState() => _FavouriteViewBodyState();
}

class _FavouriteViewBodyState extends State<FavouriteViewBody> {
  List<PropertyOffices> _properties = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();

    context.read<FavoriteCubit>().getFavouriteProperty();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocListener<FavoriteCubit, FavoriteState>(
        listener: (context, state) {
          if (state is FetchFavoriteSuccess) {
            setState(() {
              _properties =
                  state.fetchFavouriteProperty.data?.propertyOffices ?? [];
              _isLoading = false;
            });
          } else if (state is FetchFavoriteFailure) {
            setState(() {
              _isLoading = false;
            });
            showSnackBar(context, state.errorMessage);
          }
        },
        child: _isLoading
            ? const Center(child: SpinKitFadingCircle(color: lightGreen))
            : _properties.isEmpty
            ? Center(
                child: Text(
                  "There isn't Favourite Property ",
                  style:Styles.styleSemiBold16.copyWith(color: red),
                ),
              )
            : FavouritebodyViewBody(properties: _properties),
      ),
    );
  }
}
