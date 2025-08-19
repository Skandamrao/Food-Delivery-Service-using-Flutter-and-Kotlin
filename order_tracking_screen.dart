import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class OrderTrackingScreen extends StatelessWidget {
  const OrderTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final initial = const CameraPosition(target: LatLng(12.2958, 76.6394), zoom: 12); // Mysuru
    return Scaffold(
      appBar: AppBar(title: const Text('Order Tracking')),
      body: GoogleMap(
        initialCameraPosition: initial,
        markers: {
          const Marker(markerId: MarkerId('rider'), position: LatLng(12.2958, 76.6394)),
        },
        myLocationButtonEnabled: false,
        zoomControlsEnabled: false,
      ),
    );
  }
}
