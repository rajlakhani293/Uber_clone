import 'package:flutter/material.dart';

import '../domain/app_colors.dart';

class UiHelper {

  static CustomText({
    required String text,
    required double fontsize,
    String? fontfamily,
    FontWeight? fontweight,
    Color? color,
    required BuildContext context,
  }) {
    return Text(
      text,
      style: TextStyle(
        fontSize: fontsize,
        fontFamily: fontfamily ?? "regular",
        color:
            color ??
            (Theme.of(context).brightness == Brightness.dark
                ? AppColors.textdarkmode
                : AppColors.textlightmode),
        fontWeight: fontweight ?? FontWeight.normal,
      ),
    );
  }

  static CustomButton({
    required String buttonnname,
    required VoidCallback callback,
    Color? buttoncolor,
  }) {
    return SizedBox(
      height: 45,
      width: 350,
      child: ElevatedButton(
        onPressed: () {
          callback();
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.buttonlightmode,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: Text(
          buttonnname,
          style: TextStyle(
            fontSize: 16,
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontFamily: "bold",
          ),
        ),
      ),
    );
  }

  static CustomTextField({
    required String text,
    required TextInputType textinputtype,
    required BuildContext context,
    IconData? prefixIcon,
    final VoidCallback? onTap,
  }) {
    return Container(
      height: 50,
      width: 360,
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark
            ? AppColors.containerdarkmode
            : AppColors.containerlightmode,
        borderRadius: BorderRadius.circular(7),
      ),
      child: TextField(
        keyboardType: textinputtype,
        onTap: onTap,
        decoration: InputDecoration(
          hintText: text,
          prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
          hintStyle: TextStyle(
            color: Theme.of(context).brightness == Brightness.dark
                ? AppColors.hintdarkmode
                : AppColors.hintlightmode,
            fontSize: 16,
          ),
          contentPadding: EdgeInsets.symmetric(
            vertical: 12,
            horizontal: prefixIcon == null ? 12 : 0,
          ),
          border: InputBorder.none,
        ),
      ),
    );
  }

  static CustomNameField({
    required String text,
    required String labelText,
    required Icon icon,
    required TextInputType textinputtype,
    required BuildContext context,
  }) {
    return TextField(
      style: const TextStyle(fontSize: 16),
      decoration: InputDecoration(
        hintText: text,
        labelText: labelText,
        labelStyle: const TextStyle(fontWeight: FontWeight.w500),
        prefixIcon: icon,
        filled: true,
        fillColor: Theme.of(context).brightness == Brightness.dark
            ? Colors.grey[900]
            : Colors.grey[200],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.primary,
            width: 2,
          ),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 18,
        ),
      ),
    );
  }
}
