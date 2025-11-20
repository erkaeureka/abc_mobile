import 'package:abc_mobile/drawer.dart';
import 'package:flutter/material.dart';

class WorkReportPage extends StatelessWidget {
  static const String routeName = '/work_report';

  const WorkReportPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy numbers for UI – later you’ll connect real data
    const todayDistance = 45.3;
    const todayTime = "5h 20m";
    const monthDistance = 912.7;
    const monthTime = "112h 40m";

    return Scaffold(
      appBar: AppBar(
        title: const Text('Work Report'),
        backgroundColor: const Color(0xff1B4DE4),
      ),
      drawer: const AppDrawer(currentRoute: WorkReportPage.routeName),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionTitle("Today"),
            const SizedBox(height: 10),
            Row(
              children: const [
                Expanded(
                  child: _StatCard(
                    title: "Distance",
                    value: "$todayDistance km",
                    icon: Icons.route,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: _StatCard(
                    title: "Work Time",
                    value: todayTime,
                    icon: Icons.timer,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 22),
            _sectionTitle("This Month"),
            const SizedBox(height: 10),
            Row(
              children: const [
                Expanded(
                  child: _StatCard(
                    title: "Distance",
                    value: "$monthDistance km",
                    icon: Icons.directions_car_outlined,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: _StatCard(
                    title: "Work Time",
                    value: monthTime,
                    icon: Icons.access_time_filled,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 25),
            _sectionTitle("Recent Days"),
            const SizedBox(height: 10),
            Expanded(
              child: ListView(
                children: const [
                  _DayRow(day: "Mon", distanceKm: 85.4, time: "8h 10m"),
                  _DayRow(day: "Sun", distanceKm: 60.2, time: "6h 05m"),
                  _DayRow(day: "Sat", distanceKm: 72.8, time: "7h 40m"),
                  _DayRow(day: "Fri", distanceKm: 55.1, time: "5h 30m"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String text) {
    return Text(
      text,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            spreadRadius: 1,
            offset: const Offset(2, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.blueAccent),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(fontSize: 13, color: Colors.black54),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _DayRow extends StatelessWidget {
  final String day;
  final double distanceKm;
  final String time;

  const _DayRow({
    required this.day,
    required this.distanceKm,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 40,
            child: Text(
              day,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              "${distanceKm.toStringAsFixed(1)} km",
              style: const TextStyle(fontSize: 13),
            ),
          ),
          Text(
            time,
            style: const TextStyle(fontSize: 13, color: Colors.black87),
          ),
        ],
      ),
    );
  }
}
