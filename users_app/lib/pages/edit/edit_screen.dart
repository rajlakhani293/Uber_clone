import 'package:flutter/material.dart';
import 'package:user_app/pages/edit/profile_form.dart';
import 'package:user_app/pages/edit/profile_image.dart';


class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            Icons.arrow_back_ios,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
        title: Text(
          "Edit Profile",

        ),

      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 24,),
            const ProfileImage(),
            const SizedBox(height: 32,),
            EditProfilePage(),

          ],
        ),
      ),

    );
  }
}
