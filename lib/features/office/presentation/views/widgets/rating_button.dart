import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:property_management/cache/cache_healper.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/widgets/show_message.dart';
import 'package:property_management/core/widgets/show_message_to_login.dart';
import 'package:property_management/core1/api/end_points.dart';
import 'package:property_management/features/office/data/model/office_details_model.dart';
import 'package:property_management/features/office/presentation/manager/office_details/office_details_cubit.dart';
import 'package:property_management/features/office/presentation/views/widgets/rating_dialog.dart';

class RatingButton extends StatelessWidget {
  final OfficeDetailsModel office;
  const RatingButton({super.key, required this.office});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OfficeDetailsCubit>();
    final token = CacheHelper.getString(key: ApiKey.accessToken);
    final isLoggedIn = token != null && token.isNotEmpty;
    return BlocListener<OfficeDetailsCubit, OfficeDetailsState>(
      listener: (context, state) {
        if (state is RatingLoading || state is UnRatingLoading) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (_) =>
                const Center(child: SpinKitFadingCircle(color: lightGreen)),
          );
        } else if (state is RatingSuccess || state is UnRatingSuccess) {
          Navigator.pop(context);
          cubit.getOfficeDetails(id: office.id,forceRefresh: true);
          Navigator.pop(context);
        } else if (state is RatingFailure || state is UnRatingFailure) {
          Navigator.of(context).pop();
          showSnackBar(context, 'Failed !');
          Navigator.of(context).pop();
        }
      },
      child: IconButton(
        icon: Stack(
          children: [
            Icon(
              FontAwesomeIcons.star,
              size: 25,
              color: Colors.white,
              shadows: [Shadow(color: darkGreen, blurRadius: 30)],
            ),
            if (office.rating == null)
              Positioned(
                top: 4,
                right: 12,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(FontAwesomeIcons.plus, color: yellow, size: 16),
                ),
              ),
          ],
        ),
        onPressed: isLoggedIn
            ? () {
                showDialog(
                  context: context,
                  builder: (_) => RatingDialog(office: office),
                );
              }
            : () => showMessageToLogin(context),
      ),
    );
  }
}
