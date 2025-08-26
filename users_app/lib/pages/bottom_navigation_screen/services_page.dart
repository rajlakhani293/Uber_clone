import 'package:flutter/material.dart';

import '../../domain/app_colors.dart';
import '../../widgets/box_icon.dart';
import '../../widgets/double_text.dart';

class ServicesPage extends StatelessWidget {
  const ServicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: isDark
            ? AppColors.scaffolddark
            : AppColors.scaffoldlight,
        elevation: 0,
        title: Text(
          'Services',
          style: TextStyle(
            color: isDark ? Colors.white : Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 32,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        child:  Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: DoubleText(
                bigtext: 'Go anywhere, get anything',
                smalltext: '',
                func: () {},
              ),
            ),
            SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [

                BoxIcon(
                  iconPath: 'assets/icon/car.png',
                  label: 'Trip',
                  promo: true,
                  onTap: () => print('Trip tapped'),
                ),
                BoxIcon(
                  iconPath: 'assets/icon/auto.png',
                  label: 'Auto',
                  onTap: () => print('Auto tapped'),
                ),
                BoxIcon(
                  iconPath: 'assets/icon/moto.png',
                  label: 'Moto',
                  onTap: () => print('Moto tapped'),
                ),
                BoxIcon(
                  iconPath: 'assets/icon/intercity.png',
                  label: 'Intercity',
                  promo: true,
                  onTap: () => print('Intercity tapped'),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [

                BoxIcon(
                  iconPath: 'assets/icon/image 5 (no bg).png',
                  label: 'Rentals',
                  promo: true,

                ),
                BoxIcon(
                  iconPath: 'assets/icon/courier.png',
                  label: 'Courier',

                ),
                BoxIcon(
                  iconPath: 'assets/icon/key.png',
                  label: 'Key',

                ),
                BoxIcon(
                  iconPath: 'assets/icon/reserve.png',
                  label: 'Reserve',

                ),
              ],
            ),
          ],
        )
      ),
    );
  }
}
