import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:user_app/domain/app_routes.dart';
import 'package:user_app/global/global_var.dart';

class RideMapPage extends StatefulWidget {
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

  Set<Marker> markersSet = {};

  getCurrentLocationOfUser() async {
    Position positionOfUser = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.bestForNavigation,
    );
    currentPositionOfUser = positionOfUser;

    LatLng positionOfUserInLatLng = LatLng(
      currentPositionOfUser!.latitude,
      currentPositionOfUser!.longitude,
    );

    Marker userMarker = Marker(
      markerId: const MarkerId("userLocation"),
      position: positionOfUserInLatLng,
      icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
      infoWindow: const InfoWindow(title: "You are here"),
    );

    setState(() {
      markersSet.add(userMarker);
    });

    CameraPosition cameraPosition = CameraPosition(
      target: positionOfUserInLatLng,
      zoom: 14,
    );
    controllerGoogleMap!.animateCamera(
      CameraUpdate.newCameraPosition(cameraPosition),
    );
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
            markers: markersSet,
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

          // floating theme change button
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

          DraggableScrollableSheet(
            initialChildSize: 0.9,
            minChildSize: 0.3,
            maxChildSize: 0.9,
            builder: (context, scrollController) {
              final isDark = Theme.of(context).brightness == Brightness.dark;

              final List<Map<String, dynamic>> suggestions = [
                {
                  "title": "Nikol",
                  "subtitle": "Ahmedabad, Gujarat",
                  "icon": Icons.access_time,
                  "distance": "3.0 km",
                },
                {
                  "title": "Sardar Vallabhbhai Patel International",
                  "subtitle": "Hansol, Ahmedabad, Gujarat",
                  "icon": Icons.location_on,
                  "distance": "5.6 km",
                },
                {
                  "title": "Kalupur Railway Station Road",
                  "subtitle": "Kalupur Railway Station Rd, Kapasia Bazar",
                  "icon": Icons.location_on,
                  "distance": "11 km",
                },
                {
                  "title": "Ahmedabad Junction",
                  "subtitle": "Kalupur Railway Station Rd, Sakar Bazzar",
                  "icon": Icons.location_on,
                  "distance": "11 km",
                },
                {
                  "title": "Sabarmati BG Railway Station",
                  "subtitle": "Ram Nagar, Sabarmati",
                  "icon": Icons.location_on,
                  "distance": "11 km",
                },
              ];

              // rest of your code

              return Container(
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xff121212) : Colors.white,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                  boxShadow: const [
                    BoxShadow(color: Colors.black26, blurRadius: 10),
                  ],
                ),
                child: ListView(
                  controller: scrollController,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 6,
                  ),
                  children: [
                    // drag handle
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        margin: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                    Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              child: Icon(Icons.arrow_back),
                              onTap: () {
                                Navigator.pop(context);
                              },
                            ),
                            const Text(
                              "Plan your ride",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Text('      '),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: isDark
                                ? const Color(0xff121212)
                                : Colors.white,
                            border: Border.all(
                              color: isDark ? Colors.white : Color(0xff121212),
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // left side icons
                              Column(
                                children: [
                                  Container(
                                    width: 12,
                                    height: 28,
                                    decoration: BoxDecoration(
                                      color: isDark
                                          ? Colors.white
                                          : Colors.black,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  Container(
                                    width: 2,
                                    height: 30,
                                    color: Colors.grey,
                                  ),
                                  Container(
                                    width: 12,
                                    height: 12,
                                    decoration: BoxDecoration(
                                      color: isDark
                                          ? Colors.white
                                          : Colors.black,
                                      borderRadius: BorderRadius.circular(2),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(width: 12),
                              // right side fields
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    TextField(
                                      style: TextStyle(
                                        color: isDark
                                            ? Colors.white
                                            : Colors.black,
                                      ),
                                      decoration: InputDecoration(
                                        hintText: "Current location",
                                        hintStyle: TextStyle(
                                          color: isDark
                                              ? Colors.white
                                              : Colors.black,
                                        ),
                                        border: InputBorder.none,
                                        isDense: true,
                                      ),
                                    ),
                                    const Divider(color: Colors.grey),
                                    TextField(
                                      style: TextStyle(
                                        color: isDark
                                            ? Colors.white
                                            : Colors.black,
                                      ),
                                      decoration: InputDecoration(
                                        hintText: "Where to?",
                                        hintStyle: TextStyle(
                                          color: isDark
                                              ? Colors.white
                                              : Colors.black,
                                        ),
                                        border: InputBorder.none,
                                        isDense: true,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 16),
                        Column(
                          children: suggestions.map((s) {
                            return suggestionTile(
                              s["title"],
                              s["subtitle"],
                              s["icon"],
                              s["distance"],
                              isDark,
                              () {
                                Navigator.pushNamed(
                                  context,
                                  AppRoutes.choose_vehicle_page,
                                );
                              },
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

Widget suggestionTile(
  String title,
  String subtitle,
  IconData icon,
  String distance,
  bool isDark,
  VoidCallback onTap,
) {
  return GestureDetector(
    onTap: onTap,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          border: const Border(bottom: BorderSide(color: Colors.grey)),
          color: isDark ? const Color(0xff121212) : Colors.white,
        ),
        child: Row(
          children: [
            Icon(icon, color: isDark ? Colors.white70 : Colors.black54),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: isDark ? Colors.white70 : Colors.black54,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              distance,
              style: TextStyle(color: isDark ? Colors.white70 : Colors.black54),
            ),
          ],
        ),
      ),
    ),
  );
}
