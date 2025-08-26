import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../global/global_var.dart';

class RideMapPage extends StatefulWidget {
  const RideMapPage({super.key});

  @override
  State<RideMapPage> createState() => _RideMapPageState();
}

class _RideMapPageState extends State<RideMapPage> {
  final Completer<GoogleMapController> googleMapCompleterController =
      Completer<GoogleMapController>();
  GoogleMapController? controllerGoogleMap;

  String currentMapStyle = 'light';
  Position? currentPositionOfUser;

  Future<String> loadMapStyle(String path) async {
    return await rootBundle.loadString(path);
  }

  void _changeMapStyle() async {
    if (controllerGoogleMap == null) return;

    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.light_mode),
              title: const Text("Light (Default)"),
              onTap: () {
                controllerGoogleMap?.setMapStyle(null);
                setState(() => currentMapStyle = 'light');
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.dark_mode),
              title: const Text("Dark"),
              onTap: () async {
                final json = await loadMapStyle("themes/dark_style.json");
                controllerGoogleMap?.setMapStyle(json);
                setState(() => currentMapStyle = 'dark');
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.nightlight_round),
              title: const Text("Night"),
              onTap: () async {
                final json = await loadMapStyle("themes/night_style.json");
                controllerGoogleMap?.setMapStyle(json);
                setState(() => currentMapStyle = 'night');
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.style),
              title: const Text("Retro"),
              onTap: () async {
                final json = await loadMapStyle("themes/retro_style.json");
                controllerGoogleMap?.setMapStyle(json);
                setState(() => currentMapStyle = 'retro');
                Navigator.pop(context);
              },
            ),
          ],
        );
      },
    );
  }

  getCurrentLocationOfUser() async {
    Position positionOfUser = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.bestForNavigation,
    );
    currentPositionOfUser = positionOfUser;

     LatLng positionOfUserInLatLng = LatLng(currentPositionOfUser!.latitude,currentPositionOfUser!.longitude);
     CameraPosition cameraPosition = CameraPosition(target: positionOfUserInLatLng,zoom: 14);
     controllerGoogleMap!.animateCamera(CameraUpdate.newCameraPosition(cameraPosition));
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: googlePlexInitialPosition,
            mapType: MapType.normal,
            myLocationEnabled: true,
            onMapCreated: (GoogleMapController mapController) async {
              controllerGoogleMap = mapController;
              googleMapCompleterController.complete(controllerGoogleMap);

              if (isDark) {
                final json = await loadMapStyle("themes/dark_style.json");
                controllerGoogleMap?.setMapStyle(json);
                setState(() => currentMapStyle = 'dark');
              } else {
                controllerGoogleMap?.setMapStyle(null);
                setState(() => currentMapStyle = 'light');
              }
              getCurrentLocationOfUser();
            },
          ),

          // floating style change button
          Positioned(
            top: 40,
            right: 16,
            child: FloatingActionButton(
              heroTag: "style_change",
              backgroundColor: Colors.white,
              mini: true,
              onPressed: _changeMapStyle,
              child: const Icon(Icons.layers, color: Colors.black),
            ),
          ),
        ],
      ),
    );
  }
}
