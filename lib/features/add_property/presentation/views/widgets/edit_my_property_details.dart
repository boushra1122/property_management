import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/widgets/custom_button.dart';
import 'package:property_management/core/widgets/custom_confirm_dialog.dart';
import 'package:property_management/core/widgets/models/button_model.dart';
import 'package:property_management/core/widgets/show_message.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/add_property/data/model/my_property_details_model.dart';
import 'package:property_management/features/add_property/data/model/update_property_request_model.dart';
import 'package:property_management/features/add_property/presentation/manager/my_property_details/my_property_details_cubit.dart';
import 'package:property_management/features/add_property/presentation/views/widgets/custom_icon_delete_property.dart';
import 'package:property_management/features/add_property/presentation/views/widgets/my_property_details_header_section.dart';
import 'package:property_management/features/add_property/presentation/views/widgets/dynamic_property_fields.dart';
import 'package:property_management/features/add_property/presentation/views/widgets/edit_common_fields.dart';
import 'package:property_management/features/add_property/presentation/views/widgets/media_picker_button.dart';
import 'package:property_management/features/add_property/presentation/views/widgets/my_property_offices_list.dart';
import 'package:property_management/features/add_property/presentation/views/widgets/select_office_to_my_property.dart';

class EditMyPropertyDetails extends StatefulWidget {
  const EditMyPropertyDetails({super.key, required this.id});
  final int id;
  @override
  State<EditMyPropertyDetails> createState() => _EditMyPropertyDetailsState();
}

class _EditMyPropertyDetailsState extends State<EditMyPropertyDetails> {
  UpdatePropertyRequestModel updateModel = UpdatePropertyRequestModel();
  late TextEditingController streetController;
  late TextEditingController areaController;
  late TextEditingController descriptionController;
  Map<int, dynamic> initialAttributes = {};
  Map<int, dynamic> updatedAttributes = {};
  bool isInitialDataSet = false;
  @override
  void initState() {
    super.initState();
    streetController = TextEditingController();
    areaController = TextEditingController();
    descriptionController = TextEditingController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MyPropertyDetailsCubit>().getMyPropertyDetails(widget.id);
    });
  }

  void setInitialData(MyPropertyDetailsModel property) {
    if (!isInitialDataSet) {
      streetController.text = property.street;
      areaController.text = property.area.toString();
      descriptionController.text = property.description ?? "";
      initialAttributes = {
        for (var attr in property.propertyAttributes) attr.id: attr.value,
      };
      isInitialDataSet = true;
    }
  }

  @override
  void dispose() {
    streetController.dispose();
    areaController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  Future<bool> _handleBack(BuildContext context) async {
    final isModelEmpty =
        updateModel.cityId == null &&
        updateModel.street == null &&
        updateModel.area == null &&
        updateModel.description == null &&
        updateModel.procedureType == null &&
        updateModel.ownershipType == null &&
        updateModel.ownershipImage == null &&
        updateModel.video == null &&
        (updateModel.images == null || updateModel.images!.isEmpty) &&
        updatedAttributes.isEmpty;
    if (isModelEmpty) {
      return true;
    } else {
      final shouldExit = await showDialog<bool>(
        context: context,
        builder: (ctx) => CustomConfirmDialog(
          title: '',
          content:
              'There are some changes that were not saved. Do you want to undo them?',
          icon: FontAwesomeIcons.question,
          onConfirm: () {
            Navigator.pop(ctx, false);
            Navigator.pop(ctx, false);
          },
          sizeIcon: 50.h,
        ),
      );
      return shouldExit ?? false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<MyPropertyDetailsCubit>();
    return WillPopScope(
      onWillPop: () async {
        return await _handleBack(context);
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(60.h),
          child: MyPropertyDetailsHeaderSection(
            icon: FontAwesomeIcons.xmark,
            onPressed: () async {
              final canPop = await _handleBack(context);
              if (canPop) Navigator.pop(context, true);
            },
          ),
        ),
        body: BlocConsumer<MyPropertyDetailsCubit, MyPropertyDetailsState>(
          listener: (context, state) {
            if (state is MyPropertyDetailsSuccess) {
              setInitialData(state.myPropertyDetails);
            }
            if (state is UpdatePropertyLoading) {
              showDialog(
                barrierColor: Colors.white.withOpacity(0.5),
                context: context,
                barrierDismissible: false,
                builder: (_) =>
                    Center(child: SpinKitFadingCircle(color: lightGreen)),
              );
            }
            if (state is DeleteImageFromMyPropertyLoading ||
                state is DeleteVideoFromMyPropertyLoading ||
                state is DeleteShareWithOfficeLoading) {
              showDialog(
                barrierColor: Colors.white.withOpacity(0.5),
                context: context,
                barrierDismissible: false,
                builder: (_) =>
                    Center(child: SpinKitFadingCircle(color: lightGreen)),
              );
            }
            if (state is DeleteImageFromMyPropertySuccess ||
                state is DeleteVideoFromMyPropertySuccess ||
                state is DeleteShareWithOfficeSuccess) {
              Navigator.pop(context);
              showSnackBar(context, 'Deleted successfully!');
              Navigator.pop(context, true);
              cubit.getMyPropertyDetails(widget.id);
            } else if (state is DeleteImageFromMyPropertyFailure ||
                state is DeleteVideoFromMyPropertyFailure ||
                state is DeleteShareWithOfficeFailure ||
                state is DeleteMyPropertyFailure) {
              showSnackBar(context, 'Deleted failed!');
            }
            if (state is UpdatePropertySuccess) {
              Navigator.pop(context, true);
              showSnackBar(context, 'Updated successfully!');
              Navigator.pop(context, true);
            }
            if (state is UpdatePropertyFailure) {
              Navigator.pop(context);
              showSnackBar(context, state.errorMessage);
            }
          },
          builder: (context, state) {
            if (state is MyPropertyDetailsLoading) {
              return Center(child: SpinKitFadingCircle(color: lightGreen));
            } else if (state is MyPropertyDetailsFailure) {
              return Center(child: Text(state.message));
            } else if (state is MyPropertyDetailsSuccess) {
              final property = state.myPropertyDetails;
              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 20.h,
                        vertical: 8.h,
                      ),
                      child: CustomIconDeleteProperty(
                        onConfirm: () {
                          context
                              .read<MyPropertyDetailsCubit>()
                              .deleteMyProperty(property.id);
                          Navigator.pop(context);
                          Navigator.pop(context);
                          Navigator.pop(context, true);
                        },
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.h),
                      child: Column(
                        children: [
                          EditCommonFields(
                            property: property,
                            streetController: streetController,
                            areaController: areaController,
                            descriptionController: descriptionController,
                            onStreetChanged: (val) {
                              if (val != property.street) {
                                updateModel = updateModel.copyWith(street: val);
                              }
                            },
                            onAreaChanged: (val) {
                              if (val != property.area.toString()) {
                                updateModel = updateModel.copyWith(
                                  area: num.tryParse(val),
                                );
                              }
                            },
                            onDescriptionChanged: (val) {
                              if (val != (property.description ?? '')) {
                                updateModel = updateModel.copyWith(
                                  description: val,
                                );
                              }
                            },
                            onImagesSelected: (files) {
                              updateModel = updateModel.copyWith(images: files);
                            },
                            onVideoSelected: (file) {
                              updateModel = updateModel.copyWith(video: file);
                            },
                            onOwnershipImageSelected: (file) {
                              updateModel = updateModel.copyWith(
                                ownershipImage: file,
                              );
                            },
                            onCitySelected: (id) {
                              if (id != property.city.id) {
                                updateModel = updateModel.copyWith(cityId: id);
                              }
                            },
                            onProcedureTypeSelected: (val) {
                              if (val != property.procedureType) {
                                updateModel = updateModel.copyWith(
                                  procedureType: val,
                                );
                              }
                            },
                            onOwnershipTypeSelected: (val) {
                              if (val != property.ownershipType) {
                                updateModel = updateModel.copyWith(
                                  ownershipType: val,
                                );
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.h),
                      child: DynamicPropertyFields(
                        id: property.propertyType.id,
                        initialValues: initialAttributes,
                        onAttributesChanged: (updated) {
                          updatedAttributes = updated;
                        },
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        MyPropertyOfficesList(
                          propertyId: property.id,
                          state: true,
                          offices: property.propertyOffices,
                        ),
                        if (property.propertyOffices.length < 5 ||
                            property.propertyOffices.isEmpty)
                          Padding(
                            padding: EdgeInsets.all(20.h),
                            child: MediaPickerButton(
                              onPressed: () async {
                                final result = await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) {
                                      return SelectOfficeToMyProperty(
                                        excludedOffices: property
                                            .propertyOffices
                                            .map((img) => img.office.id)
                                            .toList(),
                                        isEdit: true,
                                        numberOfShareOffices:
                                            5 - property.propertyOffices.length,
                                        propertyAddedId: property.id,
                                      );
                                    },
                                  ),
                                );
                                if (result == true) {
                                  context
                                      .read<MyPropertyDetailsCubit>()
                                      .getMyPropertyDetails(widget.id);
                                }
                              },
                              label: 'Share more offices',
                              icon: FontAwesomeIcons.plus,
                            ),
                          ),
                      ],
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 20.h,
                        vertical: 20.h,
                      ),
                      child: CustomButton(
                        buttonModel: ButtonModel(
                          text: 'Save',
                          color: kListColor,
                          onTap: () {
                            final isModelEmpty =
                                updateModel.cityId == null &&
                                updateModel.street == null &&
                                updateModel.area == null &&
                                updateModel.description == null &&
                                updateModel.procedureType == null &&
                                updateModel.ownershipType == null &&
                                updateModel.ownershipImage == null &&
                                updateModel.video == null &&
                                (updateModel.images == null ||
                                    updateModel.images!.isEmpty) &&
                                updatedAttributes.isEmpty;
                            final oldImagesCount = property.images.length;
                            final newImagesCount =
                                updateModel.images?.length ?? 0;
                            final totalImages = oldImagesCount + newImagesCount;
                            if (totalImages < 3) {
                              showSnackBar(
                                context,
                                'You must have at least 3 images.',
                              );
                              return;
                            }
                            if (isModelEmpty) {
                              Navigator.pop(context, true);
                              return;
                            }
                            updateModel = updateModel.copyWith(
                              propertyAttributes: updatedAttributes,
                            );
                            if (updateModel.procedureType == 'Sale') {
                              if (updateModel.ownershipType == null ||
                                  updateModel.ownershipImage == null) {
                                showSnackBar(
                                  context,
                                  'Ownership type and Ownership image are required.',
                                );
                                return;
                              }
                            }
                            cubit.updateProperty(updateModel, property.id);
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}
