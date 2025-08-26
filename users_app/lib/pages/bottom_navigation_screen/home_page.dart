import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/domain/app_routes.dart';
import 'package:user_app/widgets/double_text.dart';
import 'package:user_app/widgets/ui_helper.dart';

import '../../domain/app_colors.dart';
import '../../domain/cubits/themecubit.dart';
import '../../widgets/box_icon.dart';

class HomePage extends StatefulWidget {
  final void Function(int)? onNavigateToPage;
  const HomePage({super.key, this.onNavigateToPage});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<String> imagePaths = [
    'assets/icon/car.png',
    'assets/icon/auto.png',
    'assets/icon/reserve.png',
    'assets/icon/intercity.png',
  ];

  final List<Map<String, dynamic>> itemList = [
    {
      "title": "Uber Auto:Pick-up right at your doorstep",
      "imagePath": "assets/banner/autocard.jpg",
      "buttonText": "Choose Auto",
      "buttonAction": "Auto",
      "color": Color(0XFFcf9e28),
    },
    {
      "title": "Comfortable,easy travel  between cities",
      "imagePath": "assets/banner/motocard.jpg",
      "buttonText": "Ride with uber",
      "buttonAction": "moto",
      "color": Color(0XFF65b3bf),
    },
    {
      "title": "Explore the city with Uber Intercity",
      "imagePath": "assets/banner/carcard.jpg",
      "buttonText": "Book intercity",
      "buttonAction": "car",
      "color": Color(0XFF7d83c1),
    },
  ];

  final List<Map<String, dynamic>> secondList = [
    {
      "title": "Request Uber XL",
      "subtitle": "Spacious comfortable SUV rides",
      "imagePath": "assets/banner/banner.png",
    },
    {
      "title": "Request Premier",
      "subtitle": "Ride with top-rated drivers",
      "imagePath": "assets/banner/banner2.png",
    },
    {
      "title": "Request Auto",
      "subtitle": "Affordable 3-wheeler rides",
      "imagePath": "assets/banner/banner3.png",
    },
    {
      "title": "Request Auto",
      "subtitle": "Affordable 3-wheeler rides",
      "imagePath": "assets/banner/banner4.png",
    },
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: isDark
            ? AppColors.scaffolddark
            : AppColors.scaffoldlight,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Image.asset(
          isDark
              ? 'assets/logo/uber_logo_darkmode.png'
              : 'assets/logo/uber_logo_lightmode.png',
          height: 30,
        ),
        actions: [
          IconButton(
            onPressed: () {
              BlocProvider.of<ThemeCubit>(context).toggletheme();
            },
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            UiHelper.CustomTextField(
              text: 'Enter your pick-up location',
              textinputtype: TextInputType.text,
              context: context,
              prefixIcon: Icons.search_rounded,
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.ride_map_page);
              },
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: DoubleText(
                bigtext: 'Suggestions',
                smalltext: 'See all',
                func: () {
                  widget.onNavigateToPage?.call(1);
                },
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                BoxIcon(
                  iconPath: 'assets/icon/auto.png',
                  label: 'Auto',
                  onTap: () {
                    Navigator.pushNamed(context, AppRoutes.ride_map_page);
                  },
                ),
                BoxIcon(
                  iconPath: 'assets/icon/car.png',
                  label: 'Trip',
                  promo: true,
                  onTap: () {
                    Navigator.pushNamed(context, AppRoutes.ride_map_page);
                  },
                ),
                BoxIcon(
                  iconPath: 'assets/icon/moto.png',
                  label: 'Moto',
                  onTap: () {
                    Navigator.pushNamed(context, AppRoutes.ride_map_page);
                  },
                ),
                BoxIcon(
                  iconPath: 'assets/icon/intercity.png',
                  label: 'Intercity',
                  onTap: () {
                    Navigator.pushNamed(context, AppRoutes.ride_map_page);
                  },
                ),
              ],
            ),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: itemList.map((item) {
                  return Container(
                    margin: EdgeInsets.only(right: 12),
                    width: size.width * 0.82,
                    decoration: BoxDecoration(
                      color: item["color"],
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          spreadRadius: 0.5,
                          blurRadius: 6,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        // LEFT SIDE FLEXIBLE
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item["title"],
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                                SizedBox(height: 12),
                                ElevatedButton(
                                  onPressed: () {
                                    final action = item["buttonAction"];
                                    if (action == "Auto") {
                                      Navigator.pushNamed(
                                        context,
                                        AppRoutes.ride_map_page,
                                      );
                                    } else if (action == "moto") {
                                      Navigator.pushNamed(
                                        context,
                                        AppRoutes.ride_map_page,
                                      );
                                      // open checkout
                                    } else if (action == "car") {
                                      Navigator.pushNamed(
                                        context,
                                        AppRoutes.ride_map_page,
                                      );
                                    }
                                  },

                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: isDark
                                        ? Colors.black
                                        : Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(24),
                                    ),
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 20,
                                      vertical: 10,
                                    ),
                                  ),
                                  child: Text(
                                    item["buttonText"],
                                    style: TextStyle(
                                      color: isDark
                                          ? Colors.white
                                          : Colors.black,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        ClipRRect(
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(16),
                            bottomRight: Radius.circular(16),
                          ),
                          child: Image.asset(
                            item["imagePath"],
                            width: 125,
                            height: 160,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
            SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: DoubleText(
                bigtext: 'Elevate your ride',
                smalltext: '',
                func: () {},
              ),
            ),
            SizedBox(height: 10),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: secondList.map((item) {
                  return Container(
                    margin: EdgeInsets.only(right: 12),
                    width: size.width * 0.7,
                    decoration: BoxDecoration(
                      color: isDark ? Color(0xff292929) : Color(0XFFeeeeee),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 4,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // IMAGE
                        ClipRRect(
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(16),
                          ),
                          child: Image.asset(
                            item["imagePath"],
                            height: 150,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item["title"],
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: isDark ? Colors.white : Colors.black,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                item["subtitle"],
                                style: TextStyle(
                                  fontSize: 14,
                                  color: isDark
                                      ? Colors.grey[300]
                                      : Colors.grey[700],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
