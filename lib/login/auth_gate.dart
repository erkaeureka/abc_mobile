import 'package:abc_mobile/login/login.dart';
import 'package:abc_mobile/service/auth.dart';
import 'package:flutter/material.dart';
import 'package:abc_mobile/dashboard/dashboard.dart';

class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  bool? isLoggedIn;

  @override
  void initState() {
    super.initState();
    _checkAuth();
  }

  Future<void> _checkAuth() async {
    await auth().checkLogin();
    setState(() {
      isLoggedIn = auth().response != null;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Still checking...
    if (isLoggedIn == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    // Not logged in → show Login page
    if (isLoggedIn == false) {
      return LoginPage(
        onLoggedIn: (p0) {
          setState(() {
            isLoggedIn = p0;
          });
        },
      );
    }

    // Logged in → show main app (dashboard with drawer)
    return const DashboardPage();
  }
}
