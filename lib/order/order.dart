import 'package:abc_mobile/drawer.dart';
import 'package:abc_mobile/objects/order.dart';
import 'package:abc_mobile/order/detail.dart';
import 'package:flutter/material.dart';

class OrdersPage extends StatelessWidget {
  static const String routeName = '/orders';

  const OrdersPage({super.key});

  List<Order> _mockOrders() {
    return [
      Order(
        id: "ORD-1001",
        customerName: "Alice Smith",
        pickupAddress: "Warehouse A, City Center",
        dropoffAddress: "Store 14, North Zone",
        status: "Assigned",
        scheduledTime: "10:30 AM",
        distanceKm: 7.4,
      ),
      Order(
        id: "ORD-1002",
        customerName: "Bob Johnson",
        pickupAddress: "Warehouse B",
        dropoffAddress: "Store 5, East Zone",
        status: "In Progress",
        scheduledTime: "11:10 AM",
        distanceKm: 12.1,
      ),
      Order(
        id: "ORD-1003",
        customerName: "Carol Lee",
        pickupAddress: "Warehouse C",
        dropoffAddress: "Customer Address, West City",
        status: "Completed",
        scheduledTime: "9:45 AM",
        distanceKm: 5.6,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final orders = _mockOrders();
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Orders'),
        backgroundColor: const Color(0xff1B4DE4),
      ),
      drawer: const AppDrawer(currentRoute: OrdersPage.routeName),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: orders.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final order = orders[index];
          return _orderCard(context, order);
        },
      ),
    );
  }

  Widget _orderCard(BuildContext context, Order order) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(
          context,
          OrderDetailsPage.routeName,
          arguments: order,
        );
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: const Offset(1, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.local_shipping_outlined,
                color: Colors.blueAccent,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    order.id,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "${order.pickupAddress} → ${order.dropoffAddress}",
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 13, color: Colors.black87),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(
                        Icons.schedule,
                        size: 14,
                        color: Colors.grey.shade600,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        order.scheduledTime,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade700,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Icon(Icons.route, size: 14, color: Colors.grey.shade600),
                      const SizedBox(width: 4),
                      Text(
                        "${order.distanceKm.toStringAsFixed(1)} km",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade700,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            _statusChip(order.status),
          ],
        ),
      ),
    );
  }

  Widget _statusChip(String status) {
    Color bg;
    Color fg;
    switch (status) {
      case "In Progress":
        bg = Colors.orange.shade50;
        fg = Colors.orange.shade800;
        break;
      case "Completed":
        bg = Colors.green.shade50;
        fg = Colors.green.shade800;
        break;
      default:
        bg = Colors.blue.shade50;
        fg = Colors.blue.shade800;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(color: fg, fontSize: 11, fontWeight: FontWeight.w600),
      ),
    );
  }
}
