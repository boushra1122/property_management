import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core/widgets/upper_waves.dart';
import 'package:property_management/core/widgets/video_player_screen.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/property/presentation/manager/property_details/property_details_cubit.dart';
import 'package:property_management/features/favourite/presentation/views/widgets/favorite_button.dart';
import 'package:property_management/features/property/presentation/views/widgets/property_details_body.dart';

class PropertyDetailsPage extends StatefulWidget {
  const PropertyDetailsPage({super.key, required this.id});
  final int id;
  @override
  State<PropertyDetailsPage> createState() => _PropertyDetailsPageState();
}

class _PropertyDetailsPageState extends State<PropertyDetailsPage> {
  @override
  void initState() {
    super.initState();
    final cubit = context.read<PropertyDetailsCubit>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      cubit.getPropertyDetails(propertyOfficeId: widget.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PropertyDetailsCubit, PropertyDetailsState>(
      buildWhen: (prev, curr) =>
          curr is PropertyDetailsLoading ||
          curr is PropertyDetailsFailure ||
          curr is PropertyDetailsSuccess,
      builder: (context, state) {
        if (state is PropertyDetailsLoading) {
          return Scaffold(
            backgroundColor: Colors.white,
            body: Center(child: SpinKitFadingCircle(color: lightGreen)),
          );
        } else if (state is PropertyDetailsFailure) {
          return Scaffold(
            backgroundColor: Colors.white,
            body: Center(
              child: Text(
                'Failed to load details properties.',
                style: Styles.styleSemiBold18.copyWith(color: red),
              ),
            ),
          );
        } else if (state is PropertyDetailsSuccess) {
          final propertyDetails = state.propertyDetails;
          final String inFavorite;
          if (propertyDetails.inFavorite == null) {
            inFavorite = 'null';
          } else if (propertyDetails.inFavorite == true) {
            inFavorite = 'true';
          } else if (propertyDetails.inFavorite == false) {
            inFavorite = 'false';
          } else {
            inFavorite = ' ';
          }
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: PreferredSize(
              preferredSize: Size.fromHeight(
                MediaQuery.of(context).size.height * 0.1,
              ),
              child: UpperWaves(
                height: MediaQuery.of(context).size.height * 0.1,
                child: Padding(
                  padding: EdgeInsets.only(top: 20.h, left: 22.h),
                  child: Row(
                    children: [
                      if (propertyDetails.video != null)
                        IconButton(
                          icon: Icon(
                            FontAwesomeIcons.solidCirclePlay,
                            shadows: [Shadow(color: darkGreen, blurRadius: 30)],
                            size: 25,
                            color: Colors.white,
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) {
                                  return VideoPlayerScreen(
                                    url: propertyDetails.video ?? '',
                                  );
                                },
                              ),
                            );
                          },
                        ),
                      FavoriteButton(id: widget.id, isFavorite: inFavorite),
                    ],
                  ),
                ),
              ),
            ),
            body: PropertyDetailsBody(
              propertyDetails: propertyDetails,
              id: widget.id,
            ),
          );
        } else {
          return Scaffold(backgroundColor: Colors.white, body: SizedBox());
        }
      },
    );
  }
}
