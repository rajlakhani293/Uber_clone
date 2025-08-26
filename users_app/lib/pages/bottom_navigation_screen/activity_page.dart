import 'package:flutter/material.dart';
import '../../domain/app_colors.dart';

class ActivityPage extends StatelessWidget {
  const ActivityPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final rideList = [
      {
        "pickup": "261, Sarkari Vasahat Road, Vastrapur, Ahmedabad, Gujarat 380054",
        "destination": "Gujarat University is located at University Road, Navrangpura, Ahmedabad - 380009, Gujarat, India",
        "fare": 250,
        "distance": 12,
        "timeEstimate": "25 min",
        "createdAt": "2025-06-30 1:23 PM",
      },
      {
        "pickup": "Sector 22",
        "destination": "Railway Station",
        "fare": 150,
        "distance": 7,
        "timeEstimate": "15 min",
        "createdAt": "2025-06-30 2:34 PM",
      },
      {
        "pickup": "Cyber Hub",
        "destination": "Connaught Place",
        "fare": 300,
        "distance": 18,
        "timeEstimate": "35 min",
        "createdAt": "2025-06-30 5:45 PM",
      },
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: isDark
            ? AppColors.scaffolddark
            : AppColors.scaffoldlight,
        elevation: 0,
        title: Text(
          'Activity',
          style: TextStyle(
            color: isDark ? Colors.white : Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 32,
          ),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: rideList.length,
        itemBuilder: (context, index) {
          final ride = rideList[index];
          return GestureDetector(
            onTap: () {
              showModalBottomSheet(
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                context: context,
                builder: (context) => DraggableScrollableSheet(
                  expand: true,
                  initialChildSize: 0.95,
                  maxChildSize: 0.95,
                  builder: (context, scrollController) {
                    return RideDetailsSheet(ride: ride);
                  },
                ),
              );
            },

            child: Card(
              color: isDark ? Color(0xff292929) : Color(0XFFeeeeee),
              margin: const EdgeInsets.symmetric(vertical: 6),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                contentPadding: EdgeInsets.symmetric(
                  vertical: 5,
                  horizontal: 13,
                ),
                leading: const Icon(Icons.auto_awesome, size: 30),
                title: Text(
                  (ride["destination"]?.toString() ?? "").length > 25
                      ? "${ride["destination"]?.toString().substring(0, 25)}"
                      : ride["destination"]?.toString() ?? "",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),

                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${ride["distance"]} km • ₹${ride["fare"]}",
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      "Date: ${ride["createdAt"]?.toString() ?? ""}",
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                trailing: ElevatedButton(
                  onPressed: () {
                    // rebook logic here
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isDark
                        ? Colors.grey.withOpacity(0.5)
                        : Colors.white.withOpacity(0.5),
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text("Rebook", style: TextStyle(fontSize: 14)),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class RideDetailsSheet extends StatelessWidget {
  final Map ride;

  const RideDetailsSheet({super.key, required this.ride});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xff121212) : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // close icon
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "Ride Details",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 6),

              // driver info
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Auto ride with",
                          style: const TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "Raj Captain",
                          style: const TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 15),
                        Text(
                          ride["createdAt"] ?? "",
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 15,
                            color: isDark ? Colors.grey[300] : Colors.grey[700],
                          ),
                        ),
                        Text(
                          "₹${ride["fare"] ?? 0.0}",
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 2,),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text(
                            "Cancelled",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ElevatedButton.icon(
                onPressed: () {
                  // receipt
                },
                icon: const Icon(Icons.receipt_long_outlined),
                label: const Text("Receipt", style: TextStyle(fontSize: 16)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: isDark
                      ? Colors.grey.withOpacity(0.5)
                      : Colors.white.withOpacity(0.5),
                ),
              ),

              const SizedBox(height: 16),

              // pickup and drop
              ListTile(
                leading: const Icon(Icons.square, size: 20),
                title: Text(
                  ride["pickup"] ?? "pickup location",
                  style: TextStyle(fontWeight: FontWeight.w500),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              ListTile(
                leading: const Icon(Icons.location_on, size: 20),
                title: Text(
                  ride["destination"] ?? "drop location",
                  style: TextStyle(fontWeight: FontWeight.w500),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
               Divider(height: 1,),
              ListTile(
                leading: const Icon(Icons.attach_money,size: 20,),
                title: const Text("No tip added"),
              ),
              Divider(height: 1,),
              ListTile(
                leading: const Icon(Icons.star_border,size: 20,),
                title: const Text("No rating"),
              ),
              Divider(height: 1,),

            ],
          ),
        ),
      ),
    );
  }
}
