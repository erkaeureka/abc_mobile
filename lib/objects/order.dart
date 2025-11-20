class Order {
  final String id;
  final String customerName;
  final String pickupAddress;
  final String dropoffAddress;
  final String status;
  final String scheduledTime;
  final double distanceKm;

  Order({
    required this.id,
    required this.customerName,
    required this.pickupAddress,
    required this.dropoffAddress,
    required this.status,
    required this.scheduledTime,
    required this.distanceKm,
  });
}
