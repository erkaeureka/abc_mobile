// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: const DashboardPage(),
//     );
//   }
// }

// class DashboardPage extends StatelessWidget {
//   const DashboardPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       drawer: _buildDrawer(),
//       body: Stack(children: [_buildHeader(), _buildMainContent(context)]),
//     );
//   }

//   // ---------------- HEADER ----------------
//   Widget _buildHeader() {
//     return Container(
//       height: 260,
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(
//           colors: [Color(0xff1B4DE4), Color(0xff062280)],
//           begin: Alignment.topCenter,
//           end: Alignment.bottomCenter,
//         ),
//         borderRadius: BorderRadius.only(
//           bottomLeft: Radius.circular(50),
//           bottomRight: Radius.circular(50),
//         ),
//       ),
//       child: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // 🔹 TOP ROW: Menu + Avatar
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Builder(
//                     builder: (context) => IconButton(
//                       icon: const Icon(Icons.menu, color: Colors.white),
//                       onPressed: () => Scaffold.of(context).openDrawer(),
//                     ),
//                   ),
//                   const CircleAvatar(
//                     radius: 22,
//                     backgroundColor: Colors.white,
//                     child: Icon(Icons.person, color: Colors.black),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 20),

//               // 🔹 Dashboard title
//               const Text(
//                 "Dashboard",
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 26,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),

//               const SizedBox(height: 5),

//               const Text(
//                 "Last Update 25 Feb 2020",
//                 style: TextStyle(color: Colors.white70, fontSize: 14),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // ---------------- MAIN PAGE CONTENT ----------------
//   Widget _buildMainContent(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.only(top: 210),
//       child: Container(
//         width: double.infinity,
//         child: GridView.count(
//           padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
//           crossAxisCount: 2,
//           crossAxisSpacing: 20,
//           mainAxisSpacing: 20,
//           children: [
//             _menuCard(Icons.person_outline, "My Account"),
//             _menuCard(Icons.local_shipping_outlined, "Inventory"),
//             _menuCard(Icons.engineering, "Search Mechanic"),
//             _menuCard(Icons.receipt_long_outlined, "Request"),
//             _menuCard(Icons.bar_chart, "Analytics"),
//             _menuCard(Icons.mail_outline, "Contact Us"),
//           ],
//         ),
//       ),
//     );
//   }

//   // ---------------- SINGLE MENU CARD ----------------
//   Widget _menuCard(IconData icon, String title) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(22),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black12,
//             blurRadius: 10,
//             spreadRadius: 1,
//             offset: const Offset(2, 4),
//           ),
//         ],
//       ),
//       child: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(icon, size: 40, color: Colors.blueAccent),
//             const SizedBox(height: 10),
//             Text(
//               title,
//               style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // ---------------- DRAWER ----------------
//   Drawer _buildDrawer() {
//     return Drawer(
//       child: ListView(
//         padding: EdgeInsets.zero,
//         children: const [
//           DrawerHeader(
//             decoration: BoxDecoration(color: Colors.blue),
//             child: Text(
//               "Menu",
//               style: TextStyle(color: Colors.white, fontSize: 22),
//             ),
//           ),
//           ListTile(leading: Icon(Icons.home_outlined), title: Text("Home")),
//           ListTile(leading: Icon(Icons.person_outline), title: Text("Profile")),
//           ListTile(
//             leading: Icon(Icons.settings_outlined),
//             title: Text("Settings"),
//           ),
//           ListTile(leading: Icon(Icons.logout), title: Text("Logout")),
//         ],
//       ),
//     );
//   }
// }
