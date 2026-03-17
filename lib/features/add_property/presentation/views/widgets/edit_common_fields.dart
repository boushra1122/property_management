import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core/widgets/custom_text_field.dart';
import 'package:property_management/core/widgets/icon_delete_section.dart';
import 'package:property_management/core/widgets/models/text_field_model.dart';
import 'package:property_management/core/widgets/network_image_widget.dart';
import 'package:property_management/core/widgets/select_dropdown.dart';
import 'package:property_management/core/widgets/show_dialog_confirm_delete.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/add_property/data/model/my_property_details_model.dart';
import 'package:property_management/features/add_property/presentation/manager/my_property_details/my_property_details_cubit.dart';
import 'package:property_management/features/add_property/presentation/views/widgets/media_picker_section.dart';
import 'package:property_management/features/add_property/presentation/views/widgets/my_property_video_player.dart';
import 'package:property_management/features/add_property/presentation/views/widgets/show_images_in_edit_page.dart';
import 'package:property_management/features/location/presentation/views/widgets/city_selector_controller.dart';

class EditCommonFields extends StatefulWidget {
  const EditCommonFields({
    super.key,
    required this.onOwnershipImageSelected,
    required this.onCitySelected,
    required this.streetController,
    required this.areaController,
    required this.descriptionController,
    required this.onProcedureTypeSelected,
    required this.onOwnershipTypeSelected,
    required this.onImagesSelected,
    required this.onVideoSelected,
    required this.onStreetChanged,
    required this.onAreaChanged,
    required this.onDescriptionChanged,
    required this.property,
  });

  final void Function(File?) onOwnershipImageSelected;
  final void Function(int) onCitySelected;

  final TextEditingController streetController;
  final TextEditingController areaController;
  final TextEditingController descriptionController;
  final void Function(String) onStreetChanged,
      onAreaChanged,
      onDescriptionChanged;

  final void Function(String) onProcedureTypeSelected;
  final void Function(String) onOwnershipTypeSelected;

  final void Function(List<File>) onImagesSelected;
  final void Function(File?) onVideoSelected;

  final MyPropertyDetailsModel property;
  @override
  State<EditCommonFields> createState() => _EditCommonFieldsState();
}

class _EditCommonFieldsState extends State<EditCommonFields> {
  String? selectedProcedureType;
  String? localOwnershipImage;
  @override
  void initState() {
    super.initState();
    selectedProcedureType = widget.property.procedureType;
    localOwnershipImage = widget.property.ownershipImage;
  }

  @override
  Widget build(BuildContext context) {
    final bool showOwnershipFields = selectedProcedureType == 'Sale';

    return Column(
      spacing: 25.h,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ShowImagesInEditPage(
          images: widget.property.images,
          propertyId: widget.property.id,
        ),
        widget.property.images.length < 9
            ? MediaPickerSection(
                maxNumberOfImage: 9 - widget.property.images.length,
                minNumberOfImage: widget.property.images.length < 3
                    ? 3 - widget.property.images.length
                    : 0,
                mode: MediaPickerMode.multiImage,
                onImagesSelected: widget.onImagesSelected,
              )
            : SizedBox(),
        widget.property.video != null
            ? Stack(
                children: [
                  Container(
                    alignment: Alignment.centerLeft,
                    padding: EdgeInsets.all(4.h),
                    width: 110.h,
                    decoration: BoxDecoration(
                      border: Border.all(color: lightGreen),
                    ),
                    child: MyPropertyVideoPlayer(
                      videoUrl: widget.property.video!,
                    ),
                  ),
                  Positioned(
                    right: 0,
                    child: IconDeleteSection(
                      onPressed: () {
                        showDialogConfirmDelete(
                          context,
                          onConfirm: () {
                            final cubit = context
                                .read<MyPropertyDetailsCubit>();
                            cubit.deleteVideoFromMyProperty(widget.property.id);
                          },
                        );
                      },
                      text: 'delete video',
                    ),
                  ),
                ],
              )
            : SizedBox(),
        widget.property.video == null
            ? MediaPickerSection(
                mode: MediaPickerMode.videoOnly,
                onVideoSelected: widget.onVideoSelected,
              )
            : SizedBox(),
        CitySelectorController(
          cityTitle: widget.property.city.name,
          onCitySelected: widget.onCitySelected,
        ),
        CustomTextField(
          textFieldModel: TextFieldModel(
            controller: widget.streetController,
            hintText: 'Street :',
            onChange: widget.onStreetChanged,
          ),
        ),
        Text('Please enter the area in m² :', style: Styles.styleRegular14),
        CustomTextField(
          textFieldModel: TextFieldModel(
            controller: widget.areaController,
            hintText: 'Area :',
            onChange: widget.onAreaChanged,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
          ),
        ),
        CustomTextField(
          textFieldModel: TextFieldModel(
            hintText: 'Description :',
            onChange: widget.onDescriptionChanged,
            controller: widget.descriptionController,
          ),
        ),
        SelectDropdown(
          title: widget.property.procedureType,
          items: kListProcedureType,
          onChanged: (value) {
            setState(() {
              selectedProcedureType = value;
              widget.onProcedureTypeSelected(value);
            });
          },
        ),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 600),
          transitionBuilder: (child, animation) {
            final offsetAnimation = Tween<Offset>(
              begin: const Offset(0, 0.1),
              end: Offset.zero,
            ).animate(animation);
            return FadeTransition(
              opacity: animation,
              child: SlideTransition(position: offsetAnimation, child: child),
            );
          },
          child: showOwnershipFields
              ? Column(
                  key: const ValueKey('ownership_fields'),
                  spacing: 25.h,
                  children: [
                    SelectDropdown(
                      title:
                          widget.property.ownershipType ?? 'Ownership Type :',
                      items: kListOwnershipType,
                      onChanged: widget.onOwnershipTypeSelected,
                    ),
                    widget.property.ownershipImage != null
                        ? Container(
                            height: 200.h,
                            width: 200.h,
                            margin: EdgeInsets.only(right: 8.h),
                            decoration: BoxDecoration(
                              border: Border.all(color: lightGreen, width: 2),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: NetworkImageWidget(
                                imageurl: widget.property.ownershipImage!,
                              ),
                            ),
                          )
                        : const SizedBox(),
                    MediaPickerSection(
                      mode: MediaPickerMode.ownershipImageOnly,
                      onOwnershipImageSelected: (file) {
                        widget.onOwnershipImageSelected(file);
                        setState(() {
                          localOwnershipImage = null;
                        });
                      },
                    ),
                  ],
                )
              : const SizedBox(),
        ),
      ],
    );
  }
}
