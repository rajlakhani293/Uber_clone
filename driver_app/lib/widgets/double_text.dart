import 'package:flutter/material.dart';
import '../domain/app_colors.dart';

class DoubleText extends StatelessWidget {
  final String bigtext;
  final String smalltext;
  final Color? color;
  final VoidCallback func;

  const DoubleText({
    super.key,
    required this.bigtext,
    required this.smalltext,
    this.color,
    required this.func,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          bigtext,
          style: TextStyle(
            color: color ??
                (isDark
                    ? AppColors.textdarkmode
                    : AppColors.textlightmode),
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        InkWell(
          onTap:func,
          child: Text(
            smalltext,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: color ??
                    (isDark
                        ? AppColors.textdarkmode
                        : AppColors.textlightmode),
              fontSize: 13,
              fontWeight: FontWeight.bold
            ),
          ),
        ),
      ],
    );
  }
}
