import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/office/data/model/office_details_model.dart';
import 'package:property_management/features/office/data/model/office_rating_request_model.dart';
import 'package:property_management/features/office/presentation/manager/office_details/office_details_cubit.dart';

class RatingDialog extends StatefulWidget {
  final OfficeDetailsModel office;
  const RatingDialog({super.key, required this.office});

  @override
  State<RatingDialog> createState() => _RatingDialogState();
}

class _RatingDialogState extends State<RatingDialog> {
  double rate = 0;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OfficeDetailsCubit>();
    final office = widget.office;
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: EdgeInsets.all(16.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Rating : $rate', style: Styles.styleSemiBold18),
            SizedBox(height: 25.h),
            RatingBar.builder(
              initialRating: office.rating?.toDouble() ?? 0,
              minRating: 1,
              direction: Axis.horizontal,
              allowHalfRating: true,
              itemCount: 5,
              updateOnDrag: true,
              itemPadding: EdgeInsetsGeometry.all(5.h),
              itemBuilder: (context, _) =>
                  Icon(FontAwesomeIcons.solidStar, color: yellow),
              onRatingUpdate: (value) => setState(() => rate = value),
            ),
            SizedBox(height: 25.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                if (office.rating != null)
                  TextButton(
                    onPressed: () async {
                      await cubit.deleteRating(
                        OfficeUnRatingRequestModel(officeId: office.id),
                      );
                    },
                    child: Text(
                      'Delete',
                      style: Styles.styleBold16.copyWith(color: red),
                    ),
                  ),
                TextButton(
                  onPressed: () async {
                    if (office.rating == null) {
                      await cubit.postRating(
                        OfficeRatingRequestModel(
                          officeId: office.id,
                          rating: rate,
                        ),
                      );
                    } else {
                      await cubit.editRating(
                        OfficeRatingRequestModel(
                          officeId: office.id,
                          rating: rate,
                        ),
                      );
                    }
                  },
                  child: Text(
                    office.rating == null ? 'Add' : 'Update',
                    style: Styles.styleBold16.copyWith(color: darkGreen),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
