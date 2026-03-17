import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/features/location/presentation/views/widgets/city_item.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/location/data/models/city_model.dart';

class CitySelector extends StatefulWidget {
  final List<CityModel> cities;
  final bool isLoading;
  final Function(CityModel) onSelected;
  final ScrollController scrollController;
  final String? cityTitle;
  const CitySelector({
    required this.cities,
    required this.isLoading,
    required this.onSelected,
    required this.scrollController,
    super.key,
    int? selectedCityId,
    this.cityTitle,
  });

  @override
  State<CitySelector> createState() => _CitySelectorState();
}

class _CitySelectorState extends State<CitySelector> {
  String? selectedCityName;
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () {
              setState(() => isExpanded = !isExpanded);
            },
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    selectedCityName ?? widget.cityTitle ?? 'Select City :',
                    style: Styles.styleMedium16,
                  ),
                ),
                Icon(
                  isExpanded
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  color: isExpanded ? lightGreen : Colors.black,
                  size: 30.h,
                ),
              ],
            ),
          ),
          SizedBox(height: 10.h),
          AnimatedCrossFade(
            duration: const Duration(milliseconds: 500),
            crossFadeState: isExpanded
                ? CrossFadeState.showFirst
                : CrossFadeState.showSecond,
            firstChild: SizedBox(
              height: 60.h,
              child: Scrollbar(
                interactive: true,
                controller: widget.scrollController,
                trackVisibility: true,
                radius: Radius.circular(10),
                thickness: 8,
                child: ListView.builder(
                  controller: widget.scrollController,
                  scrollDirection: Axis.horizontal,
                  itemCount: widget.cities.length + (widget.isLoading ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index < widget.cities.length) {
                      final city = widget.cities[index];
                      return CityItem(
                        name: city.name,
                        onTap: () {
                          setState(() {
                            selectedCityName = city.name;
                            isExpanded = false;
                          });
                          widget.onSelected(city);
                        },
                      );
                    } else {
                      return Padding(
                        padding: EdgeInsetsGeometry.symmetric(
                          horizontal: 12.h,
                          vertical: 8.h,
                        ),
                        child: SpinKitThreeBounce(color: lightGreen),
                      );
                    }
                  },
                ),
              ),
            ),
            secondChild: const SizedBox(),
          ),
        ],
      ),
    );
  }
}
