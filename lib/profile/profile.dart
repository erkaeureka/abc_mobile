import 'package:abc_mobile/drawer.dart';
import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  static const String routeName = '/profile';

  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: const Color(0xff1B4DE4),
      ),
      drawer: const AppDrawer(currentRoute: ProfilePage.routeName),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            const CircleAvatar(radius: 40, child: Icon(Icons.person, size: 40)),
            const SizedBox(height: 10),
            const Text(
              "John Driver",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 4),
            const Text(
              "driver@example.com",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 20),
            ListTile(
              leading: const Icon(Icons.phone),
              title: const Text("Phone"),
              subtitle: const Text("+1 555 0123"),
              trailing: Icon(Icons.edit, color: Colors.grey.shade600),
            ),
            ListTile(
              leading: const Icon(Icons.local_shipping_outlined),
              title: const Text("Vehicle"),
              subtitle: const Text("Truck - AB 123 CD"),
              trailing: Icon(Icons.edit, color: Colors.grey.shade600),
            ),
            ListTile(
              leading: const Icon(Icons.lock_outline),
              title: const Text("Change Password"),
              trailing: Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
