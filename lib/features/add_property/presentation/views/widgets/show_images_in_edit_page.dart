import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/widgets/icon_delete_section.dart';
import 'package:property_management/core/widgets/network_image_widget.dart';
import 'package:property_management/core/widgets/show_dialog_confirm_delete.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/add_property/data/model/my_property_details_model.dart';
import 'package:property_management/features/add_property/presentation/manager/my_property_details/my_property_details_cubit.dart';

class ShowImagesInEditPage extends StatelessWidget {
  const ShowImagesInEditPage({
    super.key,
    required this.images,
    required this.propertyId,
  });
  final List<PropertyImage> images;
  final int propertyId;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200.h,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: images.length,
        itemBuilder: (context, index) {
          return Stack(
            children: [
              Container(
                height: 200.h,
                width: 200.h,
                margin: EdgeInsets.only(right: 8.h),
                decoration: BoxDecoration(
                  border: Border.all(color: lightGreen, width: 2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: NetworkImageWidget(imageurl: images[index].imageUrl),
                ),
              ),
              Positioned(
                child: IconDeleteSection(
                  onPressed: () {
                    showDialogConfirmDelete(
                      context,
                      onConfirm: () {
                        final cubit = context.read<MyPropertyDetailsCubit>();
                        cubit.deleteImageFromMyProperty(images[index].id);
                        // Navigator.pop(context);
                      },
                    );
                  },
                  text: 'delete image',
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
