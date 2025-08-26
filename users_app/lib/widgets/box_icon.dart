import 'package:flutter/material.dart';

class BoxIcon extends StatelessWidget {
  final String iconPath;
  final String label;
  final bool promo;
  final VoidCallback? onTap;

  const BoxIcon({
    super.key,
    required this.iconPath,
    required this.label,
    this.promo = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final promoColor = isDark ? Color(0xff292929) : Color(0XFFeeeeee);

    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        height: 110,
        width: 80,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              height: 90,
              width: 80,
              decoration: BoxDecoration(
                color: promoColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    iconPath,
                    height: 40,
                    width: 40,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    label,
                    style:  TextStyle(color: isDark ? Colors.white :Colors.black),
                  ),
                ],
              ),
            ),
            if (promo)
              Positioned(
                top: -13,
                left: 0,
                right: 0,
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text(
                      'Promo',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );

  }
}
