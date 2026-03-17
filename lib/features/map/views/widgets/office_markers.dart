import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:latlong2/latlong.dart';
import 'package:location/location.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/features/office/presentation/manager/office/office_cubit.dart';
import 'package:property_management/features/office/presentation/views/office_details_page.dart';

class OfficeMarkers {
  static List<Marker> buildMarkers({
    required OfficeState state,
    required LocationData currentLocation,
    required BuildContext context,
  }) {
    final markers = <Marker>[];
    markers.add(
      Marker(
        width: 60,
        height: 60,
        point: LatLng(currentLocation.latitude!, currentLocation.longitude!),
        child: const Icon(Icons.my_location, color: lightGreen, size: 35),
      ),
    );
    if (state is OfficeMapSuccess) {
      for (var office in state.office) {
        markers.add(
          Marker(
            width: 80,
            height: 80,
            point: LatLng(office.latitude, office.longitude),
            child: IconButton(
              tooltip: office.name,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => OfficeDetailsPage(id: office.id),
                  ),
                );
              },
              icon: const Icon(
                FontAwesomeIcons.locationDot,
                color: red,
                size: 40,
              ),
            ),
          ),
        );
      }
    }
    return markers;
  }
}
