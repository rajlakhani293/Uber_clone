import 'package:flutter/material.dart';
import 'package:user_app/domain/app_routes.dart';
import '../../domain/app_colors.dart';
import '../../domain/shared_preferences/user_data.dart';

class AccountPage extends StatefulWidget {
  const AccountPage({super.key});

  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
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
          'My Account',
          style: TextStyle(
            color: isDark ? Colors.white : Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 30,
          ),
        ),
        actions: [
          Container(
            margin: EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              color: isDark ? Color(0xff292929) : Color(0XFFeeeeee),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              onPressed: () {
                Navigator.pushNamed(context, AppRoutes.settings_page);
              },
              icon: Icon(
                Icons.settings_outlined,

                color: isDark ? Colors.grey : Colors.black,
              ),
              color: isDark ? Colors.white : Colors.black,
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildProfileSection(context),
            const SizedBox(height: 20),
            _buildMenuSection(context),
          ],
        ),
      ),
    );
  }
}

Widget _buildProfileSection(BuildContext context) {
  final isDark = Theme.of(context).brightness == Brightness.dark;

  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(24),
    decoration: BoxDecoration(
      color: isDark ? Colors.grey[850] : Colors.grey[100],
      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(24)),
    ),
    child: Column(
      children: [
        const CircleAvatar(
          radius: 50,
          backgroundImage: AssetImage('assets/images/avatarman.png'),
        ),
        const SizedBox(height: 16),
        Text(
          UserData.name ?? 'No Name',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          UserData.email ?? 'No Email',
          style: TextStyle(
            fontSize: 18,
            color: isDark ? Colors.white70 : Colors.black87,
          ),
        ),
        const SizedBox(height: 14),
        OutlinedButton(
          style: OutlinedButton.styleFrom(
            padding: EdgeInsets.symmetric(horizontal: 32),
            side: BorderSide(
              color: isDark ? Colors.white70 : Colors.black12,
              width: 2,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: () {
            Navigator.pushNamed(context, AppRoutes.edit_page);
          },
          child: Text(
            'Edit Profile',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ),
      ],
    ),
  );
}

Widget _buildMenuSection(BuildContext context) {
  final isDark = Theme.of(context).brightness == Brightness.dark;

  final menuItems = [
    {'icon': Icons.umbrella_rounded, 'title': 'Ride insurance'},
    {'icon': Icons.message, 'title': 'Messages'},
    {'icon': Icons.help_outline, 'title': 'Help Center'},
    {'icon': Icons.logout_outlined, 'title': 'Logout'},
  ];

  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: Column(
      children: menuItems.map((item) {
        return Container(
          margin: const EdgeInsets.only(bottom: 8),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: isDark ? Color(0xff292929) : Color(0XFFeeeeee),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: ListTile(
            leading: Icon(
              item['icon'] as IconData,
              color: isDark ? Colors.white : Colors.black,
            ),
            title: Text(
              item['title'] as String,
              style: TextStyle(
                color: isDark
                    ? AppColors.textdarkmode
                    : AppColors.textlightmode,
                fontSize: 18,
                fontWeight: FontWeight.w400,
              ),
            ),
            trailing: Icon(
              Icons.chevron_right,
              color: isDark ? Colors.grey[400] : Colors.grey[600],
            ),
            onTap: () {
              final title = item['title'];

              if (title == 'Logout') {
                _showLogoutDialog(context);
              } else if (title == 'Ride insurance') {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('$title is under construction.'),
                    duration: Duration(seconds: 2),
                  ),
                );
              } else if (title == 'Messages' || title == 'Help Center') {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('$title is under construction.'),
                    duration: Duration(seconds: 2),
                  ),
                );
              }
            },
          ),
        );
      }).toList(),
    ),
  );
}

void _showLogoutDialog(BuildContext context) {
  final isDark = Theme.of(context).brightness == Brightness.dark;

  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark ? Color(0xff292929) : Color(0XFFeeeeee),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.logout_rounded,
              size: 32,
              color: isDark ? Colors.white : Colors.black,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Are you sure you want to logout?',
            textAlign: TextAlign.center,
            style: TextStyle(color: isDark ? Colors.white : Colors.black),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    side: BorderSide(
                      color: isDark ? Colors.grey[700]! : Colors.grey[300]!,
                      width: 1.2,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text('Cancel'),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isDark
                        ? Color(0xff292929)
                        : Color(0XFFeeeeee),
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text('Logout'),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
