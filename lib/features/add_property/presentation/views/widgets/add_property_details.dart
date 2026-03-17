import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/core/widgets/show_message.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/add_property/presentation/manager/add_property/add_property_cubit.dart';
import 'package:property_management/core/widgets/header_section.dart';
import 'package:property_management/features/add_property/presentation/views/widgets/property_form_validator.dart';
import 'package:property_management/features/add_property/presentation/views/widgets/add_property_mapper.dart';
import 'package:property_management/features/add_property/presentation/views/widgets/submit_property_button.dart';
import 'package:property_management/features/add_property/presentation/views/widgets/common_inputs_property.dart';
import 'package:property_management/features/add_property/presentation/views/widgets/dynamic_property_fields.dart';
import 'package:property_management/features/add_property/presentation/views/widgets/select_office_to_my_property.dart';

class AddPropertyDetails extends StatefulWidget {
  final int propertyTypeId;
  final String propertyTypeName;

  const AddPropertyDetails({
    super.key,
    required this.propertyTypeId,
    required this.propertyTypeName,
  });

  @override
  State<AddPropertyDetails> createState() => _AddPropertyDetailsState();
}

class _AddPropertyDetailsState extends State<AddPropertyDetails> {
  final streetController = TextEditingController();
  final areaController = TextEditingController();
  final descriptionController = TextEditingController();

  String? selectedProcedureType;
  String? selectedOwnershipType;
  int? selectedCityId;

  File? ownershipImageFile;
  File? selectedVideo;
  List<File> selectedImages = [];
  Map<int, dynamic> selectedAttributes = {};

  final _formKey = GlobalKey<FormState>();

  void _submitProperty(BuildContext context) {
    if (!_formKey.currentState!.validate()) return;

    final missingFields = PropertyFormValidator.validate(
      selectedCityId: selectedCityId,
      selectedProcedureType: selectedProcedureType,
      street: streetController.text,
      selectedImages: selectedImages,
      selectedAttributes: selectedAttributes,
      selectedOwnershipType: selectedOwnershipType,
      ownershipImageFile: ownershipImageFile,
    );

    if (missingFields.isNotEmpty) {
      showSnackBar(
        context,
        'Please fill all required fields: ${missingFields.join(", ")}',
      );
      return;
    }

    final model = AddPropertyMapper.toRequestModel(
      cityId: selectedCityId!,
      street: streetController.text,
      area: double.parse(areaController.text),
      description: descriptionController.text,
      procedureType: selectedProcedureType!,
      ownershipType: selectedOwnershipType,
      ownershipImage: ownershipImageFile,
      images: selectedImages,
      video: selectedVideo,
      propertyTypeId: widget.propertyTypeId,
      attributes: selectedAttributes,
    );
    context.read<AddPropertyCubit>().postProperty(model);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              HeaderSection(
                height: 0.15,
                topPadding: 40.h,
                title: widget.propertyTypeName,
              ),
              Padding(
                padding: EdgeInsets.all(25.h),
                child: Column(
                  children: [
                    CommonInputsProperty(
                      onImagesSelected: (files) {
                        setState(() => selectedImages = files);
                      },
                      onVideoSelected: (file) =>
                          setState(() => selectedVideo = file),
                      onOwnershipImageSelected: (file) =>
                          ownershipImageFile = file,
                      onCitySelected: (id) => selectedCityId = id,
                      streetController: streetController,
                      areaController: areaController,
                      descriptionController: descriptionController,
                      onProcedureTypeSelected: (type) =>
                          setState(() => selectedProcedureType = type),
                      onOwnershipTypeSelected: (type) =>
                          setState(() => selectedOwnershipType = type),
                    ),
                    SizedBox(height: 25.h),
                    DynamicPropertyFields(
                      id: widget.propertyTypeId,
                      onAttributesChanged: (attributesData) =>
                          selectedAttributes = attributesData,
                    ),
                    SizedBox(height: 50.h),
                    BlocConsumer<AddPropertyCubit, AddPropertyState>(
                      listener: (context, state) {
                        if (state is AddPropertySuccess) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => SelectOfficeToMyProperty(
                                isEdit: false,
                                numberOfShareOffices: 5,excludedOffices: [],
                                propertyAddedId: state.propertyAddedId,
                              ),
                            ),
                          );
                        } else if (state is AddPropertyFailure) {
                          showSnackBar(context, state.errorMessage);
                        }
                      },
                      builder: (context, state) {
                        return SubmitPropertyButton(
                          onSubmit: () => _submitProperty(context),
                          isLoading: state is AddPropertyLoading,
                        );
                      },
                    ),
                    SizedBox(height: 50.h),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      // floatingActionButton: FloatingActionButtonMap(),
    );
  }
}
