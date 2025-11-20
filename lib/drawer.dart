import 'package:abc_mobile/order/order.dart';
import 'package:abc_mobile/profile/profile.dart';
import 'package:abc_mobile/report/report.dart';
import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  final String currentRoute;
  const AppDrawer({super.key, required this.currentRoute});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const UserAccountsDrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xff1B4DE4), Color(0xff062280)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            accountName: Text('John Driver'),
            accountEmail: Text('driver@example.com'),
            currentAccountPicture: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.person, size: 32, color: Colors.black),
            ),
          ),
          _drawerItem(
            context,
            icon: Icons.dashboard_outlined,
            title: 'Dashboard',
            route: '/',
          ),
          _drawerItem(
            context,
            icon: Icons.list_alt_outlined,
            title: 'Orders',
            route: OrdersPage.routeName,
          ),
          _drawerItem(
            context,
            icon: Icons.timer_outlined,
            title: 'Work Report',
            route: WorkReportPage.routeName,
          ),
          _drawerItem(
            context,
            icon: Icons.person_outline,
            title: 'Profile',
            route: ProfilePage.routeName,
          ),
        ],
      ),
    );
  }

  Widget _drawerItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String route,
  }) {
    final bool selected = currentRoute == route;
    return ListTile(
      leading: Icon(icon, color: selected ? Colors.blue : Colors.grey[700]),
      title: Text(
        title,
        style: TextStyle(
          color: selected ? Colors.blue : Colors.black,
          fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
        ),
      ),
      selected: selected,
      onTap: () {
        Navigator.pop(context); // close drawer
        if (!selected) {
          Navigator.pushReplacementNamed(context, route);
        }
      },
    );
  }
}
