import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:latlong2/latlong.dart';
import 'package:location/location.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/map/views/widgets/office_markers.dart';
import 'package:property_management/features/office/presentation/manager/office/office_cubit.dart';

class MapBody extends StatelessWidget {
  final MapController mapController;
  final LocationData currentLocation;

  const MapBody({
    super.key,
    required this.mapController,
    required this.currentLocation,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OfficeCubit, OfficeState>(
      builder: (context, state) {
        final markers = OfficeMarkers.buildMarkers(
          state: state,
          currentLocation: currentLocation,
          context: context,
        );
        return Stack(
          children: [
            FlutterMap(
              mapController: mapController,
              options: MapOptions(
                initialCenter: LatLng(
                  currentLocation.latitude!,
                  currentLocation.longitude!,
                ),
                maxZoom: 18,
                minZoom: 3,
                initialZoom: 12,
              ),
              children: [
                TileLayer(
                  urlTemplate:
                      "https://api.maptiler.com/maps/streets/{z}/{x}/{y}.png?key=SlEDag0FN1wGriJ2P7CR",
                  userAgentPackageName:
                      'com.example.property_management_system',
                ),
                MarkerLayer(markers: markers),
              ],
            ),
            IconButton(
              icon: Icon(
                FontAwesomeIcons.rotate,
                color: lightGreen,
                size: 25.h,
              ),
              onPressed: () {
                context.read<OfficeCubit>().getOfficesMap(forceRefresh: true);
              },
            ),
          ],
        );
      },
    );
  }
}
