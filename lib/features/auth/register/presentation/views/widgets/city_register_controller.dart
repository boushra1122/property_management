import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/features/auth/register/presentation/manager/RegisterFormState/register_form_state_cubit.dart';
import 'package:property_management/features/location/data/models/city_model.dart';
import 'package:property_management/features/location/presentation/manager/city/city_cubit.dart';
import 'package:property_management/features/location/presentation/views/city_selector.dart';

class CityRegisterController extends StatefulWidget {
  final RegisterFormStateCubit registerCubit;

  const CityRegisterController({super.key, required this.registerCubit});

  @override
  State<CityRegisterController> createState() => _CityRegisterControllerState();
}

class _CityRegisterControllerState extends State<CityRegisterController> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    final cityCubit = context.read<CityCubit>();
    if (cityCubit.state is CityInitial) {
      cityCubit.getInitialCities();
    }

    _scrollController = ScrollController()
      ..addListener(() {
        if (_scrollController.position.pixels >=
                _scrollController.position.maxScrollExtent - 200 &&
            context.read<CityCubit>().state is! CityLoadingMore) {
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
        return CitySelector(
          cities: state is CitySuccess
              ? state.city
              : state is CityLoadingMore
              ? state.currentCities
              : [],
          isLoading: state is CityLoading || state is CityLoadingMore,
          selectedCityId: widget.registerCubit.state.cityId,
          scrollController: _scrollController,
          onSelected: (CityModel selected) {
            widget.registerCubit.selectCity(selected.id, selected.name);
          },
        );
      },
    );
  }
}
