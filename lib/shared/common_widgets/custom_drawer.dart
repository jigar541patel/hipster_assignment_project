import 'package:flutter/material.dart';

import '../utils/app_color.dart';
import 'tabbar_title.dart';

class CustomDrawer extends StatelessWidget{
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 250,
      color: AppColor.primaryColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: AppColor.primaryDarkColor),
            child: Center(
              child: TabbarTitle(iconSize: MediaQuery.of(context).size),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home, color: Colors.white),
            title:
                const Text('Dashboard', style: TextStyle(color: Colors.white)),
            onTap: () {},
          ),
          ListTile(
            leading:
                const Icon(Icons.account_circle_outlined, color: Colors.white),
            title: const Text('Manage Employees',
                style: TextStyle(color: Colors.white)),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.holiday_village, color: Colors.white),
            title: const Text('Leave Request',
                style: TextStyle(color: Colors.white)),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.settings, color: Colors.white),
            title: const Text('Master Setting',
                style: TextStyle(color: Colors.white)),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.white),
            title: const Text('Logout', style: TextStyle(color: Colors.white)),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}