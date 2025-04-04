import 'package:flutter/material.dart';
import 'package:pafcosta/constants/text_font_style.dart';

import '../gen/colors.gen.dart';

class CustomEndDrawer extends StatelessWidget {
  const CustomEndDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: AppColors.cF1C400),
            child: Center(
              child: Text(
                "Menu",
                style: TextFontStyle.textStyle18c000000NunitoSansW700,
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text("Profile"),
            onTap: () {
              Navigator.pop(context);
              // Navigate to Profile Screen
            },
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text("Settings"),
            onTap: () {
              Navigator.pop(context);
              // Navigate to Settings Screen
            },
          ),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text("Logout"),
            onTap: () {
              Navigator.pop(context);
              // Logout logic
            },
          ),
        ],
      ),
    );
  }
}
