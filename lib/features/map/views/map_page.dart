import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:latlong2/latlong.dart';
import 'package:location/location.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/features/map/views/widgets/floating_action_button_map.dart';
import 'package:property_management/features/map/views/widgets/map_body.dart';
import 'package:property_management/features/office/presentation/manager/office/office_cubit.dart';

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  final MapController mapController = MapController();
  LocationData? currentLocation;
  StreamSubscription<LocationData>? _locationSubscription;

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
    context.read<OfficeCubit>().getOfficesMap();
  }

  Future<void> _getCurrentLocation() async {
    var location = Location();
    try {
      var userLocation = await location.getLocation();
      if (!mounted) return;
      setState(() {
        currentLocation = userLocation;
      });
    } on Exception {
      currentLocation = null;
    }
    _locationSubscription = location.onLocationChanged.listen((newLocation) {
      if (!mounted) return;
      setState(() {
        currentLocation = newLocation;
      });
    });
  }

  @override
  void dispose() {
    _locationSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: currentLocation == null
          ? const Center(child: SpinKitFadingCircle(color: lightGreen))
          : MapBody(
              mapController: mapController,
              currentLocation: currentLocation!,
            ),
      floatingActionButton: FloatingActionButtonMap(
        onPressed: () {
          if (currentLocation != null) {
            mapController.move(
              LatLng(currentLocation!.latitude!, currentLocation!.longitude!),
              14.0,
            );
          }
        },
      ),
    );
  }
}
