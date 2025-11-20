import 'package:abc_mobile/objects/order.dart';
import 'package:flutter/material.dart';

class OrderDetailsPage extends StatelessWidget {
  static const String routeName = '/order_details';

  final Order order;
  const OrderDetailsPage({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(order.id),
        backgroundColor: const Color(0xff1B4DE4),
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _label("Customer"),
            Text(
              order.customerName,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            _label("Pickup Location"),
            Text(order.pickupAddress),
            const SizedBox(height: 16),
            _label("Dropoff Location"),
            Text(order.dropoffAddress),
            const SizedBox(height: 16),
            Row(
              children: [
                _chip(icon: Icons.schedule, text: order.scheduledTime),
                const SizedBox(width: 10),
                _chip(
                  icon: Icons.route,
                  text: "${order.distanceKm.toStringAsFixed(1)} km",
                ),
                const SizedBox(width: 10),
                _chip(icon: Icons.info_outline, text: order.status),
              ],
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.navigation_outlined),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  backgroundColor: const Color(0xff1B4DE4),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        "Navigation / map integration coming later",
                      ),
                    ),
                  );
                },
                label: const Text(
                  "Start Navigation",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _label(String text) {
    return Text(
      text.toUpperCase(),
      style: TextStyle(
        fontSize: 12,
        color: Colors.grey.shade600,
        letterSpacing: 0.7,
      ),
    );
  }

  Widget _chip({required IconData icon, required String text}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.blueGrey.shade50,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: Colors.blueGrey.shade700),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(fontSize: 12, color: Colors.blueGrey.shade800),
          ),
        ],
      ),
    );
  }
}
