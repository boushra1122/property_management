import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/widgets/show_message.dart';
import 'package:property_management/core/widgets/show_message_to_login.dart';
import 'package:property_management/features/favourite/data/models/favorite_request_model.dart';
import 'package:property_management/features/favourite/presentation/manager/favorite/favorite_cubit.dart';

class FavoriteButton extends StatefulWidget {
  final String isFavorite;
  final int id;

  const FavoriteButton({super.key, required this.isFavorite, required this.id});

  @override
  State<FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<FavoriteButton> {
  late String _isFavorite;

  @override
  void initState() {
    super.initState();
    _isFavorite = widget.isFavorite;
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<FavoriteCubit, FavoriteState>(
      listener: (context, state) {
        if (state is AddFavoriteSuccess) {
          setState(() => _isFavorite = 'true');
        } else if (state is DeleteFavoriteSuccess) {
          setState(() => _isFavorite = 'false');
        } else if (state is AddFavoriteFailure ||
            state is DeleteFavoriteFailure) {
          showSnackBar(context, 'Failed to do the work !');
        }
      },
      child: IconButton(
        icon: Icon(
          _isFavorite == 'true'
              ? FontAwesomeIcons.heartCircleCheck
              : FontAwesomeIcons.heart,
          size: 25,
          color: Colors.white,
          shadows: [Shadow(color: darkGreen, blurRadius: 30)],
        ),
        onPressed: () {
          final model = FavoriteRequestModel(propertyOfficeId: widget.id);
          if (_isFavorite == 'null') {
            showMessageToLogin(context);
          } else if (_isFavorite == 'true') {
            context.read<FavoriteCubit>().deleteFavorite(model);
          } else {
            context.read<FavoriteCubit>().postFavorite(model);
          }
        },
      ),
    );
  }
}
