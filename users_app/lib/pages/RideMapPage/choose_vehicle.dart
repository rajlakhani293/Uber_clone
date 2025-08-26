import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:user_app/global/global_var.dart';

class ChooseVehicle extends StatefulWidget {
  const ChooseVehicle({super.key});

  @override
  State<ChooseVehicle> createState() => _ChooseVehicleState();
}

class _ChooseVehicleState extends State<ChooseVehicle> {
  final Completer<GoogleMapController> googleMapCompleterController =
      Completer<GoogleMapController>();
  GoogleMapController? controllerGoogleMap;

  String currentMapStyle = 'light';
  Position? currentPositionOfUser;

  final DraggableScrollableController chooseTripController =
      DraggableScrollableController();

  final confirmDetailsController = DraggableScrollableController();

  bool showChooseTripSheet = true;
  bool showConfirmDetailsSheet = false;

  Map<String, dynamic>? selectedVehicle;

  Future<String> loadMapStyle(String path) async {
    return await rootBundle.loadString(path);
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
  void dispose() {
    chooseTripController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final vehicleOptions = [
      {
        "name": "Auto",
        "icon": "assets/icon/auto.png",
        "capacity": 3,
        "time": "8:56 PM · 4 min",
        "price": 50.0,
        "oldPrice": 60.0,
        "note": "Pay directly to driver, cash/UPI only",
      },
      {
        "name": "Moto",
        "icon": "assets/icon/moto.png",
        "capacity": 1,
        "time": "8:56 PM · 4 min",
        "price": 26.48,
        "oldPrice": 29.42,
        "note": "Affordable, motorcycle rides",
      },
      {
        "name": "Uber Go",
        "icon": "assets/icon/car.png",
        "capacity": 4,
        "time": "8:55 PM · 3 min",
        "price": 149.93,
        "oldPrice": 159.52,
        "note": "Affordable compact rides",
      },
      {
        "name": "Moto Saver",
        "icon": "assets/icon/intercity.png",
        "capacity": 1,
        "time": "8:55 PM · 3 min",
        "price": 24.38,
        "oldPrice": 27.09,
        "note": "Wait a little for discounted Moto rides",
      },
    ];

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

          // back button
          Positioned(
            top: 40,
            left: 16,
            child: FloatingActionButton(
              heroTag: "style_change",
              backgroundColor: isDark ? Colors.grey : Colors.white,
              mini: true,
              onPressed: () {
                if (showConfirmDetailsSheet) {
                  setState(() {
                    showConfirmDetailsSheet = false;
                    showChooseTripSheet = true;
                  });

                  Future.delayed(const Duration(milliseconds: 100), () {
                    if (chooseTripController.isAttached) {
                      chooseTripController.animateTo(
                        0.5,
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    }
                  });
                } else {
                  Navigator.pop(context);
                }
              },

              shape: const CircleBorder(),
              child: Icon(
                Icons.arrow_back,
                color: isDark ? Colors.white : Colors.black,
                size: 24,
              ),
            ),
          ),

          // choose vehicle sheet
          if (showChooseTripSheet)
            DraggableScrollableSheet(
              controller: chooseTripController,
              initialChildSize: 0.5,
              minChildSize: 0.3,
              maxChildSize: 0.9,
              builder: (context, scrollController) {
                return buildChooseTripSheet(
                  vehicleOptions,
                  scrollController,
                  isDark,
                );
              },
            ),

          // confirm details sheet
          if (showConfirmDetailsSheet && selectedVehicle != null)
            DraggableScrollableSheet(
              initialChildSize: 0.45,
              minChildSize: 0.3,
              maxChildSize: 0.45,
              builder: (context, scrollController) {
                return buildConfirmDetailsSheet(
                  selectedVehicle!,
                  scrollController,
                  isDark,
                );
              },
            ),
        ],
      ),
    );
  }

  Widget buildChooseTripSheet(
    List<Map<String, dynamic>> options,
    ScrollController scrollController,
    bool isDark,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xff121212) : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
        boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 10)],
      ),
      child: ListView(
        controller: scrollController,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        children: [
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
          Center(
            child: Text(
              "Choose a trip",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 10),
          const Divider(height: 1),
          const SizedBox(height: 16),
          ...options.map((v) {
            return Card(
              color: isDark ? const Color(0xff292929) : const Color(0xFFeeeeee),
              margin: const EdgeInsets.symmetric(vertical: 7, horizontal: 4),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 2,
              child: ListTile(
                leading: Image.asset(
                  v["icon"]! as String,
                  height: 50,
                  width: 50,
                ),
                title: Row(
                  children: [
                    Text(
                      v["name"]! as String,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(width: 6),
                    const Icon(Icons.person, size: 14),
                    Text(
                      " ${v["capacity"]}",
                      style: const TextStyle(fontSize: 12),
                    ),
                  ],
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(v["time"]! as String),
                    Text(
                      v["note"]! as String,
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                  ],
                ),
                trailing: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "₹${(v["price"] as double).toStringAsFixed(2)}",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    if (v["oldPrice"] != null)
                      Text(
                        "₹${v["oldPrice"]}",
                        style:  TextStyle(
                          fontSize: 12,
                          decoration: TextDecoration.lineThrough,
                          decorationColor: isDark ? Colors.grey : Colors.black,
                          decorationThickness: 2,
                          color: isDark ? Colors.white : Colors.black,
                        ),
                      ),
                  ],
                ),
                onTap: () {
                  setState(() {
                    selectedVehicle = v;
                    showChooseTripSheet = false;
                    showConfirmDetailsSheet = true;
                  });

                  Future.delayed(const Duration(milliseconds: 100), () {
                    if (confirmDetailsController.isAttached) {
                      confirmDetailsController.animateTo(
                        0.5,
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    }
                  });
                },
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget buildConfirmDetailsSheet(
    Map<String, dynamic> v,
    ScrollController scrollController,
    bool isDark,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xff121212) : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
        boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 10)],
      ),
      child: ListView(
        controller: scrollController,
        padding: const EdgeInsets.all(16),
        children: [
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
          Center(
            child: Text(
              "Confirm details",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          Center(
            child: Text(
              "Prices are lower than usual",
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 5),
          const Divider(height: 1),
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                v["icon"] ?? "assets/icon/default.png",
                fit: BoxFit.contain,
                scale: 6,
              ),
            ],
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        v["name"] ?? "",
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Icon(Icons.person, size: 17),
                      Text(
                        "${v["capacity"]}",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        v["time"] ?? "",
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        v["note"] ?? "",
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    "₹${v["price"]?.toStringAsFixed(2)}",
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "₹${v["oldPrice"]?.toStringAsFixed(2)}",
                    style:  TextStyle(
                      fontSize: 14,
                      decoration: TextDecoration.lineThrough,
                      decorationColor: isDark ? Colors.grey : Colors.black,
                      decorationThickness: 2,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 25),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: isDark ? Colors.white : Colors.black,
              foregroundColor: isDark ? Colors.black : Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text(
              "Confirm",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
