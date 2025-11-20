import 'package:abc_mobile/drawer.dart';
import 'package:abc_mobile/order/order.dart';
import 'package:abc_mobile/profile/profile.dart';
import 'package:abc_mobile/report/report.dart';
import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(currentRoute: '/'),
      body: Stack(
        children: [_buildHeader(context), _buildDashboardGrid(context)],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      height: 260,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xff1B4DE4), Color(0xff062280)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(40),
          bottomRight: Radius.circular(40),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // menu + avatar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Builder(
                    builder: (context) => IconButton(
                      icon: const Icon(Icons.menu, color: Colors.white),
                      onPressed: () => Scaffold.of(context).openDrawer(),
                    ),
                  ),
                  const CircleAvatar(
                    radius: 22,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, color: Colors.black),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Text(
                "Dashboard",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                "Welcome back, John",
                style: TextStyle(color: Colors.white70, fontSize: 14),
              ),
              const SizedBox(height: 16),
              // quick stats row
              Row(
                children: [
                  _smallStatCard(label: "Today Distance", value: "45.3 km"),
                  const SizedBox(width: 12),
                  _smallStatCard(label: "Today Work Time", value: "5h 20m"),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _smallStatCard({required String label, required String value}) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.15),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(color: Colors.white70, fontSize: 12),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDashboardGrid(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 220),
      child: GridView.count(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 20),
        crossAxisCount: 2,
        crossAxisSpacing: 18,
        mainAxisSpacing: 18,
        children: [
          _menuCard(
            icon: Icons.list_alt_outlined,
            title: "My Orders",
            onTap: () {
              Navigator.pushNamed(context, OrdersPage.routeName);
            },
          ),
          _menuCard(
            icon: Icons.timer_outlined,
            title: "Work Report",
            onTap: () {
              Navigator.pushNamed(context, WorkReportPage.routeName);
            },
          ),
          _menuCard(
            icon: Icons.navigation_outlined,
            title: "Current Trip",
            onTap: () {
              // later: navigate to live map screen
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Current trip screen coming soon"),
                ),
              );
            },
          ),
          _menuCard(
            icon: Icons.person_outline,
            title: "Profile",
            onTap: () {
              Navigator.pushNamed(context, ProfilePage.routeName);
            },
          ),
        ],
      ),
    );
  }

  Widget _menuCard({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(22),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              spreadRadius: 1,
              offset: const Offset(2, 4),
            ),
          ],
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 40, color: Colors.blueAccent),
              const SizedBox(height: 10),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
