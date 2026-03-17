import 'package:flutter/material.dart';
import 'package:property_management/core/widgets/select_dropdown.dart';
import 'package:property_management/features/location/data/models/state_model.dart';

class StateSelector extends StatelessWidget {
  final List<StateModel> items;
  final int? selectedStateId;
  final bool isLoading;
  final void Function(StateModel) onSelected;

  const StateSelector({
    super.key,
    required this.items,
    required this.selectedStateId,
    required this.isLoading,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SelectDropdown(
      title: 'Select State:',
      isLoading: isLoading,
      items: items.map((e) => e.name).toList(),
      onChanged: (value) {
        final selected = items.firstWhere((e) => e.name == value);
        onSelected(selected);
      },
    );
  }
}
