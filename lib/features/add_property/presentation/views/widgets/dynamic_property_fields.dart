import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/core/widgets/custom_text_field.dart';
import 'package:property_management/core/widgets/models/text_field_model.dart';
import 'package:property_management/core/widgets/select_dropdown.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/add_property/presentation/manager/property_attributes/property_attributes_cubit.dart';
import 'package:property_management/features/add_property/presentation/views/widgets/checkbox_tile.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:property_management/core/utils/constants_seedra.dart';

class DynamicPropertyFields extends StatefulWidget {
  final Function(Map<int, dynamic>) onAttributesChanged;
  final Map<int, dynamic>? initialValues;
  final int id;
  const DynamicPropertyFields({
    super.key,
    required this.onAttributesChanged,
    this.initialValues,
    required this.id,
  });

  @override
  State<DynamicPropertyFields> createState() => _DynamicPropertyFieldsState();
}

class _DynamicPropertyFieldsState extends State<DynamicPropertyFields> {
  final Map<int, dynamic> _attributeValues = {};
  final Map<int, TextEditingController> _controllers = {};
  final Map<int, dynamic> _modifiedAttributes = {};

  @override
  void initState() {
    super.initState();
    if (widget.initialValues != null) {
      widget.initialValues!.forEach((key, value) {
        _attributeValues[key] = value;
        if (value is String || value is num) {
          _controllers[key] = TextEditingController(text: value.toString());
        }
      });
    }
    context.read<PropertyAttributesCubit>().getAttributesByTypeId(widget.id);
  }

  void _updateAttribute(int id, dynamic value) {
    final originalValue = widget.initialValues?[id];
    setState(() {
      _attributeValues[id] = value;
      if (value == originalValue) {
        _modifiedAttributes.remove(id);
      } else {
        _modifiedAttributes[id] = value;
      }
    });
    widget.onAttributesChanged(Map.from(_modifiedAttributes));
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PropertyAttributesCubit, PropertyAttributesState>(
      builder: (context, state) {
        if (state is PropertyAttributesLoading) {
          return const Center(child: SpinKitFadingCircle(color: lightGreen));
        } else if (state is PropertyAttributesFailure) {
          return Center(child: Text('Error: ${state.errorMessage}'));
        } else if (state is PropertyAttributesSuccess) {
          final attributes = state.response.attributes;
          if (widget.initialValues == null) {
            for (var attribute in attributes) {
              if (attribute.type == 'checkbox' &&
                  !_modifiedAttributes.containsKey(attribute.id)) {
                _modifiedAttributes[attribute.id] = false;
              }
            }
            WidgetsBinding.instance.addPostFrameCallback((_) {
              widget.onAttributesChanged(Map.from(_modifiedAttributes));
            });
          }
          return Column(
            children: attributes.map((attribute) {
              final initialValue = _attributeValues[attribute.id];
              Widget field;
              switch (attribute.type) {
                case 'select':
                  final selectedOption = attribute.options.firstWhere(
                    (o) =>
                        o.id.toString() == initialValue?.toString() ||
                        o.name.toString() == initialValue?.toString(),
                    orElse: () => attribute.options.first,
                  );
                  final isEditMode =
                      widget.initialValues != null && initialValue != null;
                  final title = isEditMode
                      ? '${attribute.name}: ${selectedOption.name}'
                      : attribute.name;
                  field = SelectDropdown(
                    title: title,
                    items: attribute.options.map((e) => e.name).toList(),
                    onChanged: (val) {
                      final option = attribute.options.firstWhere(
                        (o) => o.name == val,
                      );
                      _updateAttribute(attribute.id, option.id);
                    },
                  );
                  break;
                case 'number':
                case 'text':
                  _controllers.putIfAbsent(
                    attribute.id,
                    () => TextEditingController(
                      text: initialValue?.toString() ?? '',
                    ),
                  );
                  field = CustomTextField(
                    textFieldModel: TextFieldModel(
                      hintText: attribute.name,
                      controller: _controllers[attribute.id],
                      keyboardType: attribute.type == 'number'
                          ? const TextInputType.numberWithOptions(decimal: true)
                          : TextInputType.text,
                      onChange: (val) => _updateAttribute(attribute.id, val),
                    ),
                  );
                  break;
                case 'checkbox':
                  final boolValue = (initialValue is bool)
                      ? initialValue
                      : initialValue?.toString().toLowerCase() == 'true';
                  field = CheckboxTile(
                    title: attribute.name,
                    value: boolValue,
                    onChanged: (val) => _updateAttribute(attribute.id, val),
                  );
                  break;
                default:
                  field = Text('Unsupported attribute type: ${attribute.type}');
              }
              return Padding(
                padding: EdgeInsets.symmetric(vertical: 12.h),
                child: field,
              );
            }).toList(),
          );
        }
        return const SizedBox();
      },
    );
  }
}
