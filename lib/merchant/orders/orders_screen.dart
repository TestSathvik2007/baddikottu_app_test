import 'package:flutter/material.dart';
import 'order_model.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({Key? key}) : super(key: key);

  @override
  OrdersScreenState createState() => OrdersScreenState();
}

class OrdersScreenState extends State<OrdersScreen> {
  Order? selectedOrder;
  OrderStatus? activeFilter = OrderStatus.pending;

  Color _statusColor(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return Colors.orange;
      case OrderStatus.accepted:
        return Colors.blue;
      case OrderStatus.rejected:
        return Colors.red;
      case OrderStatus.ready:
        return Colors.purple;
      case OrderStatus.completed:
        return Colors.green;
    }
  }

  void resetSelection() {
    setState(() {
      selectedOrder = null;
    });
  }

  void updateOrderStatus(OrderStatus newStatus) {
    setState(() {
      if (selectedOrder != null) {
        // Find and update the order in the list
        final index = orders.indexWhere((o) => o.id == selectedOrder!.id);
        if (index != -1) {
          orders[index] = Order(
            id: orders[index].id,
            itemCount: orders[index].itemCount,
            totalAmount: orders[index].totalAmount,
            status: newStatus,
          );
          selectedOrder = orders[index];
        }
      }
    });
  }

  void showOrderDetails(Order order) {
    setState(() {
      selectedOrder = order;
    });
  }

  final List<Order> orders = [
    Order(
      id: "A102",
      itemCount: 3,
      totalAmount: 120,
      status: OrderStatus.pending,
    ),
    Order(
      id: "A103",
      itemCount: 5,
      totalAmount: 260,
      status: OrderStatus.ready,
    ),
    Order(
      id: "A104",
      itemCount: 2,
      totalAmount: 80,
      status: OrderStatus.completed,
    ),
  ];

  Widget _filterChip(String label, OrderStatus? status) {
    final isActive = activeFilter == status;

    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: isActive,
        onSelected: (_) {
          setState(() {
            activeFilter = status; // ← null when "All" is pressed
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (selectedOrder == null) {
      final visibleOrders = activeFilter == null
          ? orders
          : orders.where((o) => o.status == activeFilter).toList();

      return Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                _filterChip("All", null),
                _filterChip("New", OrderStatus.pending),
                _filterChip("Preparing", OrderStatus.accepted),
                _filterChip("Ready", OrderStatus.ready),
              ],
            ),
          ),
          Expanded(
            child: OrdersListView(
              onOrderTap: showOrderDetails,
              orders: visibleOrders,
              activeFilter: activeFilter,
            ),
          ),
        ],
      );
    } else {
      return OrderDetailsView(
        order: selectedOrder!,
        onBack: () {
          setState(() {
            selectedOrder = null;
          });
        },
        onStatusChange: (newStatus) {
          updateOrderStatus(newStatus);
        },
        statusColor: _statusColor,
      );
    }
  }
}

class OrdersListView extends StatelessWidget {
  final Function(Order) onOrderTap;
  final List<Order> orders;
  final OrderStatus? activeFilter;

  const OrdersListView({
    Key? key,
    required this.onOrderTap,
    required this.orders,
    required this.activeFilter,
  }) : super(key: key);

  Color _statusColor(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return Colors.orange;
      case OrderStatus.accepted:
        return Colors.blue;
      case OrderStatus.rejected:
        return Colors.red;
      case OrderStatus.ready:
        return Colors.purple;
      case OrderStatus.completed:
        return Colors.green;
    }
  }

  Widget _statusBadge(OrderStatus status) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: _statusColor(status).withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status.name.toUpperCase(),
        style: TextStyle(
          color: _statusColor(status),
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _emptyState() {
    String message;

    switch (activeFilter) {
      case OrderStatus.pending:
        message = "No new orders right now.\nYou're all caught up.";
        break;
      case OrderStatus.accepted:
        message = "No orders being prepared.";
        break;
      case OrderStatus.ready:
        message = "No orders ready for pickup.";
        break;
      default:
        message = "No orders yet.\nOrders will appear here.";
    }

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Text(
          message,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.grey, fontSize: 16),
        ),
      ),
    );
  }

  Widget _orderCard(Order order) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Order #${order.id}",
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text("${order.itemCount} items"),
                Text("₹${order.totalAmount}"),
              ],
            ),
            _statusBadge(order.status),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (orders.isEmpty) {
      return _emptyState();
    }

    return ListView.builder(
      itemCount: orders.length,
      itemBuilder: (context, index) {
        final order = orders[index];
        return InkWell(
          onTap: () => onOrderTap(order),
          child: _orderCard(order),
        );
      },
    );
  }
}

class OrderDetailsView extends StatelessWidget {
  final Order order;
  final VoidCallback onBack;
  final Function(OrderStatus) onStatusChange;
  final Color Function(OrderStatus) statusColor;

  const OrderDetailsView({
    Key? key,
    required this.order,
    required this.onBack,
    required this.onStatusChange,
    required this.statusColor,
  }) : super(key: key);

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
          Text(value),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton(icon: const Icon(Icons.arrow_back), onPressed: onBack),
              Text(
                "Order #${order.id}",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _infoRow("Items", "${order.itemCount}"),
          _infoRow("Total", "₹${order.totalAmount}"),
          _infoRow("Status", order.status.name.toUpperCase()),
          const SizedBox(height: 24),

          // Action buttons based on order status
          if (order.status == OrderStatus.pending)
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => onStatusChange(OrderStatus.rejected),
                    child: const Text("Reject"),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => onStatusChange(OrderStatus.accepted),
                    child: const Text("Accept"),
                  ),
                ),
              ],
            ),

          if (order.status == OrderStatus.accepted)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => onStatusChange(OrderStatus.ready),
                child: const Text("Mark as Ready"),
              ),
            ),

          if (order.status == OrderStatus.ready)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => onStatusChange(OrderStatus.completed),
                child: const Text("Order Picked Up"),
              ),
            ),
        ],
      ),
    );
  }
}
