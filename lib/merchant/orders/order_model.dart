enum OrderStatus { pending, accepted, ready, completed, rejected }

class Order {
  final String id;
  final int itemCount;
  final double totalAmount;
  OrderStatus status;

  Order({
    required this.id,
    required this.itemCount,
    required this.totalAmount,
    required this.status,
  });
}
