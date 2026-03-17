import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/features/location/presentation/views/city_selector.dart';
import 'package:property_management/features/location/data/models/city_model.dart';
import 'package:property_management/features/location/presentation/manager/city/city_cubit.dart';

class CitySelectorController extends StatefulWidget {
  final Function(int) onCitySelected;
  final String? cityTitle;
  const CitySelectorController({
    super.key,
    required this.onCitySelected,
    this.cityTitle,
  });

  @override
  State<CitySelectorController> createState() => _CitySelectorControllerState();
}

class _CitySelectorControllerState extends State<CitySelectorController> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<CityCubit>().getInitialCities();
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
              _scrollController.position.maxScrollExtent - 200 &&
          (context.read<CityCubit>().state is! CityLoadingMore)) {
        context.read<CityCubit>().getMoreCities();
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CityCubit, CityState>(
      builder: (context, state) {
        final List<CityModel> cities = switch (state) {
          CitySuccess s => s.city,
          CityLoadingMore l => l.currentCities,
          _ => [],
        };
        final isLoading = state is CityLoadingMore;
        return CitySelector(
          cityTitle: widget.cityTitle,
          cities: cities,
          isLoading: isLoading,
          scrollController: _scrollController,
          onSelected: (city) => widget.onCitySelected(city.id),
        );
      },
    );
  }
}
