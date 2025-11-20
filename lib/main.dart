import 'package:abc_mobile/dashboard/dashboard.dart';
import 'package:abc_mobile/objects/order.dart';
import 'package:abc_mobile/order/detail.dart';
import 'package:abc_mobile/order/order.dart';
import 'package:abc_mobile/profile/profile.dart';
import 'package:abc_mobile/report/report.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const DriverApp());
}

class DriverApp extends StatelessWidget {
  const DriverApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Driver App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xff1B4DE4),
        scaffoldBackgroundColor: const Color(0xffF3F5F9),
      ),
      // Named routes for easy navigation
      routes: {
        '/': (context) => const DashboardPage(),
        OrdersPage.routeName: (context) => const OrdersPage(),
        WorkReportPage.routeName: (context) => const WorkReportPage(),
        ProfilePage.routeName: (context) => const ProfilePage(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == OrderDetailsPage.routeName) {
          final order = settings.arguments as Order;
          return MaterialPageRoute(
            builder: (_) => OrderDetailsPage(order: order),
          );
        }
        return null;
      },
    );
  }
}

/// Simple order model for UI demo

// ---------------------------------------------------------------------------
// REUSABLE APP DRAWER
// ---------------------------------------------------------------------------



// ---------------------------------------------------------------------------
// DASHBOARD PAGE
// ---------------------------------------------------------------------------

// ---------------------------------------------------------------------------
// ORDERS LIST PAGE
// ---------------------------------------------------------------------------

// ---------------------------------------------------------------------------
// ORDER DETAILS PAGE
// ---------------------------------------------------------------------------

// ---------------------------------------------------------------------------
// WORK REPORT PAGE (total work time + distance UI)
// ---------------------------------------------------------------------------


// ---------------------------------------------------------------------------
// PROFILE PAGE
// ---------------------------------------------------------------------------

