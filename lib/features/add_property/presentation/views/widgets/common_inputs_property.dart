import 'dart:io';

import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core/widgets/custom_text_field.dart';
import 'package:property_management/core/widgets/models/text_field_model.dart';
import 'package:property_management/core/widgets/select_dropdown.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/add_property/presentation/views/widgets/media_picker_section.dart';
import 'package:property_management/features/location/presentation/views/widgets/city_selector_controller.dart';

class CommonInputsProperty extends StatefulWidget {
  const CommonInputsProperty({
    super.key,
    required this.onImagesSelected,
    required this.onVideoSelected,
    required this.onOwnershipImageSelected,
    required this.onCitySelected,
    required this.streetController,
    required this.areaController,
    required this.descriptionController,
    required this.onProcedureTypeSelected,
    required this.onOwnershipTypeSelected,
  });

  final void Function(List<File>) onImagesSelected;
  final void Function(File?) onVideoSelected;
  final void Function(File?) onOwnershipImageSelected;
  final void Function(int) onCitySelected;

  final TextEditingController streetController;
  final TextEditingController areaController;
  final TextEditingController descriptionController;

  final void Function(String) onProcedureTypeSelected;
  final void Function(String) onOwnershipTypeSelected;

  @override
  State<CommonInputsProperty> createState() => _CommonInputsPropertyState();
}

class _CommonInputsPropertyState extends State<CommonInputsProperty> {
  String? selectedProcedureType;

  @override
  Widget build(BuildContext context) {
    final showOwnershipFields = selectedProcedureType == 'Sale';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MediaPickerSection(
          mode: MediaPickerMode.multiImage,
          onImagesSelected: widget.onImagesSelected,
        ),
        SizedBox(height: 25.h),
        MediaPickerSection(
          mode: MediaPickerMode.videoOnly,
          onVideoSelected: widget.onVideoSelected,
        ),
        SizedBox(height: 25.h),
        CitySelectorController(onCitySelected: widget.onCitySelected),
        SizedBox(height: 25.h),
        CustomTextField(
          textFieldModel: TextFieldModel(
            controller: widget.streetController,
            hintText: 'Street :',
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Street is required';
              }
              return null;
            },
          ),
        ),
        SizedBox(height: 25.h),
        Text('Please enter the area in m² :', style: Styles.styleRegular14),
        CustomTextField(
          textFieldModel: TextFieldModel(
            controller: widget.areaController,
            hintText: 'Area :',
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Area is required';
              }
              return null;
            },
          ),
        ),
        SizedBox(height: 25.h),
        CustomTextField(
          textFieldModel: TextFieldModel(
            hintText: 'Description :',
            controller: widget.descriptionController,
          ),
        ),
        SizedBox(height: 25.h),
        SelectDropdown(
          title: 'Procedure Type :',
          items: kListProcedureType,
          onChanged: (value) {
            setState(() => selectedProcedureType = value);
            widget.onProcedureTypeSelected(value);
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
                  children: [
                    SizedBox(height: 25.h),
                    SelectDropdown(
                      title: 'Ownership Type :',
                      items:kListOwnershipType,
                      onChanged: widget.onOwnershipTypeSelected,
                    ),
                    SizedBox(height: 25.h),
                    MediaPickerSection(
                      mode: MediaPickerMode.ownershipImageOnly,
                      onOwnershipImageSelected: widget.onOwnershipImageSelected,
                    ),
                  ],
                )
              : const SizedBox(),
        ),
      ],
    );
  }
}
