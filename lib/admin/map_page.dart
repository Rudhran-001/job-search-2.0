import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  LatLng? _currentLocation;
  final Location _location = Location();

  // 🔹 INTERN COMPANY LOCATION
  static const LatLng internCompanyLocation =
      LatLng(13.100904064492044, 80.1575910664078);

  final Set<Marker> _markers = {
    const Marker(
      markerId: MarkerId('intern_company'),
      position: internCompanyLocation,
      infoWindow: InfoWindow(
        title: 'Intern Company',
        snippet: 'My Internship Location',
      ),
    ),
  };

  int _markerCounter = 0;

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  Future<void> _getCurrentLocation() async {
    bool serviceEnabled;
    PermissionStatus permissionGranted;

    serviceEnabled = await _location.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await _location.requestService();
      if (!serviceEnabled) return;
    }

    permissionGranted = await _location.hasPermission();
    if (permissionGranted == PermissionStatus.denied) {
      permissionGranted = await _location.requestPermission();
      if (permissionGranted != PermissionStatus.granted) return;
    }

    final locationData = await _location.getLocation();

    setState(() {
      _currentLocation =
          LatLng(locationData.latitude!, locationData.longitude!);
    });
  }

  void _onLongPress(LatLng position) {
    setState(() {
      _markerCounter++;

      _markers.add(
        Marker(
          markerId: MarkerId('company_$_markerCounter'),
          position: position,
          infoWindow: InfoWindow(
            title: 'New Company $_markerCounter',
            snippet: 'Tap to add details',
          ),
          icon: BitmapDescriptor.defaultMarkerWithHue(
            BitmapDescriptor.hueAzure,
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_currentLocation == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      body: GoogleMap(
        initialCameraPosition: const CameraPosition(
          target: internCompanyLocation,
          zoom: 14,
        ),
        markers: _markers,
        myLocationEnabled: true,
        myLocationButtonEnabled: true,
        zoomControlsEnabled: false,
        onLongPress: _onLongPress, // 👈 MULTI-PIN
      ),
    );
  }
}
