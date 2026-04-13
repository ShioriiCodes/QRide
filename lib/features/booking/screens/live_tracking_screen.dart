import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:qride_app/core/constants/app_constants.dart';
import 'package:qride_app/shared/widgets/driver_info_card.dart';
import 'package:qride_app/shared/widgets/map_not_configured_view.dart';

class LiveTrackingScreen extends StatelessWidget {
  const LiveTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Live Tracking')),
      body: Stack(
        children: [
          if (AppConstants.hasGoogleMapsKey)
            const GoogleMap(
              initialCameraPosition: CameraPosition(
                target: LatLng(9.748, 118.731),
                zoom: 14,
              ),
            )
          else
            const MapNotConfiguredView(),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: DriverInfoCard(
                name: 'Juan Dela Cruz',
                vehicle: 'Honda TMX • ABC 1234',
                statusText: 'Driver is on the way',
                onChat: () {},
                onCall: () {},
              ),
            ),
          ),
        ],
      ),
    );
  }
}
