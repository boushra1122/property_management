import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/add_property/data/model/property_type_model.dart';
import 'package:property_management/features/property/presentation/manager/property/property_cubit.dart';
import 'package:property_management/features/property/presentation/views/widgets/top_bar_item.dart';

class TopBarTabs extends StatefulWidget {
  const TopBarTabs({
    super.key,
    required this.initialIndex,
    required this.propertyTypes,
  });

  final int initialIndex;
  final List<PropertyTypeModel> propertyTypes;

  @override
  State<TopBarTabs> createState() => _TopBarTabsState();
}

class _TopBarTabsState extends State<TopBarTabs> {
  late int selectedIndex;
  late final ScrollController _scrollController;
  late final List<PropertyTypeModel> allTypes;
  @override
  void initState() {
    super.initState();
    selectedIndex = widget.initialIndex;
    _scrollController = ScrollController();
    allTypes = [
      PropertyTypeModel(id: -1, name: " All "),
      ...widget.propertyTypes,
    ];
    final cubit = context.read<PropertyCubit>();
    cubit.selectPropertyType(allTypes[selectedIndex].id);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToSelectedTab();
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToSelectedTab() {
    double offset = selectedIndex * 80;
    _scrollController.animateTo(
      offset,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PropertyCubit>();
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 5.h),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: shadowColor!,
            blurRadius: 1,
            offset: const Offset(0, 1),
          ),
        ],
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: lightGreen, width: 2.h),
        ),
      ),
      child: SingleChildScrollView(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        child: Row(
          children: List.generate(
            allTypes.length,
            (index) => InkWell(
              onTap: () {
                setState(() {
                  selectedIndex = index;
                  _scrollToSelectedTab();
                });
                cubit.selectPropertyType(allTypes[index].id);
              },
              child: TopBarItem(
                title: allTypes[index].name,
                isSelected: selectedIndex == index,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
