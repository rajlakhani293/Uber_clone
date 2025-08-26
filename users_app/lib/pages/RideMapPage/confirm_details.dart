import 'package:flutter/material.dart';

class ConfirmDetails extends StatelessWidget {
  final Map<String, dynamic> vehicleData;

  const ConfirmDetails({
    super.key,
    required this.vehicleData,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // drag handle
        Center(
          child: Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.only(top: 8, bottom: 16),
            decoration: BoxDecoration(
              color: Colors.grey,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Confirm your ride",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Image.asset(
                        vehicleData["icon"],
                        height: 40,
                        width: 40,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        vehicleData["name"],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    "₹${(vehicleData["price"] as double).toStringAsFixed(2)}",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              Text(
                vehicleData["note"],
                style: const TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Booking confirmed!")),
                    );
                  },
                  child: const Text("Confirm Ride"),
                ),
              )
            ],
          ),
        ),
      ],
    );
  }
}
