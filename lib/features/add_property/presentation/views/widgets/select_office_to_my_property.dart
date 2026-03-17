import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/widgets/show_message.dart';
import 'package:property_management/features/add_property/presentation/manager/add_property/add_property_cubit.dart';
import 'package:property_management/features/add_property/presentation/views/widgets/add_property_done.dart';
import 'package:property_management/features/add_property/presentation/views/widgets/my_property_share_office_list.dart';
import 'package:property_management/features/add_property/presentation/views/widgets/confirm_button.dart';
import 'package:property_management/features/add_property/data/model/add_with_office_request_model.dart';
import 'package:property_management/features/office/presentation/manager/office/office_cubit.dart';
import 'package:property_management/core/widgets/header_section.dart';

class SelectOfficeToMyProperty extends StatefulWidget {
  final int propertyAddedId;
  final int numberOfShareOffices;
  final bool isEdit;
  final List<int> excludedOffices;
  const SelectOfficeToMyProperty({
    super.key,
    required this.propertyAddedId,
    required this.numberOfShareOffices,
    required this.isEdit,
    required this.excludedOffices,
  });

  @override
  State<SelectOfficeToMyProperty> createState() =>
      _SelectOfficeToMyPropertyState();
}

class _SelectOfficeToMyPropertyState extends State<SelectOfficeToMyProperty> {
  final ScrollController _scrollController = ScrollController();
  final Set<int> _selectedOffices = {};
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    final cubit = context.read<OfficeCubit>()..getOffices();
    _scrollController.addListener(() => cubit.handleScroll(_scrollController));
    context.read<AddPropertyCubit>().stream.listen((state) {
      if (!mounted) return;
      if (state is AddPropertyWithOfficeSuccess) {
        setState(() => _isLoading = false);
        Navigator.pop(context, true);
      } else if (state is AddPropertyWithOfficeFailure) {
        setState(() => _isLoading = false);
        showSnackBar(context, state.errorMessage);
      } else if (state is AddPropertyWithOfficeLoading) {
        setState(() => _isLoading = true);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onOfficeToggle(int officeId) {
    setState(() {
      if (_selectedOffices.contains(officeId)) {
        _selectedOffices.remove(officeId);
      } else if (_selectedOffices.length < widget.numberOfShareOffices) {
        _selectedOffices.add(officeId);
      } else {
        showSnackBar(
          context,
          'You can choose a maximum of ${widget.numberOfShareOffices} offices.',
        );
      }
    });
  }

  void _onConfirm() {
    if (_selectedOffices.isEmpty) {
      widget.isEdit
          ? Navigator.pop(context)
          : Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    AddPropertyDone(des: 'The property has been published '),
              ),
            );
    } else {
      final model = AddWithOfficeRequestModel(
        idOffice: _selectedOffices.toList(),
      );
      context.read<AddPropertyCubit>().postPropertyWithOffice(
        model,
        widget.propertyAddedId,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          backgroundColor: Colors.white,
          body: Column(
            children: [
              const HeaderSection(
                height: 0.15,
                topPadding: 40,
                title: 'Select Office',
              ),
              Expanded(
                child: MyPropertyShareOfficeList(
                  excludedOffices: widget.excludedOffices,
                  scrollController: _scrollController,
                  selectedOffices: _selectedOffices,
                  onOfficeToggle: _onOfficeToggle,
                ),
              ),
              ConfirmButton(
                selectedCount: _selectedOffices.length,
                onConfirm: _onConfirm,
              ),
            ],
          ),
        ),
        if (_isLoading)
          Container(
            color: Colors.white.withOpacity(0.3),
            child: const Center(child: SpinKitFadingCircle(color: lightGreen)),
          ),
      ],
    );
  }
}
