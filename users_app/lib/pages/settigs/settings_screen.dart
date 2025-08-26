import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/cubits/themecubit.dart';
import '../../domain/cubits/themestates.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool pushNotifications = true;
  bool emailNotifications = false;
  bool isDarkMode = true;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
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
        title: const Text("Settings"),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildSection(context, 'Appearance', [_buildThemeToggle(context)]),
            _buildSection(context, 'Notifications', [
              _buildSwitchTile(
                context,
                'Push Notifications',
                'Receive push notifications about orders and promotions',
                pushNotifications,
                    (value) {
                  setState(() => pushNotifications = value);
                },
              ),
              _buildSwitchTile(
                context,
                'Email Notifications',
                'Receive email updates about your orders',
                emailNotifications,
                    (value) {
                  setState(() => emailNotifications = value);
                },
              ),
            ]),
            _buildSection(context, 'Privacy', [
              _buildNavigationTile(
                context,
                'Privacy Policy',
                'View our privacy policy',
                Icons.privacy_tip_outlined,
                onTap: () {
                  _showSnackbar(context, "Privacy Policy", "This page is under development");
                },
              ),
              _buildNavigationTile(
                context,
                'Terms of Services',
                'Read our terms of services',
                Icons.description_outlined,
                onTap: () {
                  _showSnackbar(context, "Terms of Services", "This page is under development");
                },
              ),
            ]),
            _buildSection(context, 'About', [
              _buildNavigationTile(
                context,
                'App Version',
                '1.0.0',
                Icons.info_outline,
                onTap: () {
                  _showSnackbar(context, "App Version", "1.0.0");
                },
              ),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(BuildContext context, String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
          child: Text(title, style: Theme.of(context).textTheme.titleMedium),
        ),
        ...children,
      ],
    );
  }

  Widget _buildThemeToggle(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return BlocBuilder<ThemeCubit, ThemeStates>(
      builder: (context, themeState) {
        final isDarkMode = themeState is DarkThemeStates;
        final targetModeTitle = isDarkMode ? "Light Mode" : "Dark Mode";
        final targetModeIcon = isDarkMode ? Icons.light_mode : Icons.dark_mode;

        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: isDarkMode
                    ? Colors.black.withOpacity(0.2)
                    : Colors.grey.withOpacity(0.1),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: ListTile(
            leading: Icon(
              targetModeIcon,
              color:  isDark ? Colors.white : Colors.black,
            ),
            title: Text(targetModeTitle),
            trailing: Switch.adaptive(
              value: isDarkMode,
              onChanged: (_) {
                context.read<ThemeCubit>().toggletheme();
                _showSnackbar(
                  context,
                  targetModeTitle,
                  "Switched to $targetModeTitle",
                );
              },
              activeColor: isDark ? Colors.white : Colors.black,
            ),
          ),
        );
      },
    );

  }


  Widget _buildSwitchTile(
      BuildContext context,
      String title,
      String subtitle,
      bool value,
      void Function(bool) onChanged,
      ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.black.withOpacity(0.2) : Colors.grey.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: Switch(
          value: value,
          onChanged: onChanged,
          activeColor: isDark ? Colors.white : Colors.black,
        ),
      ),
    );
  }

  Widget _buildNavigationTile(
      BuildContext context,
      String title,
      String subtitle,
      IconData icon, {
        VoidCallback? onTap,
      }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.black.withOpacity(0.2) : Colors.grey.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        leading: Icon(icon, color: isDark ? Colors.white : Colors.black),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }

  void _showSnackbar(BuildContext context, String title, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("$title: $message")),
    );
  }
}
