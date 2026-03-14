import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'order_model.dart';
import 'providers/orders_provider.dart';

// ── Main screen ───────────────────────────────────────────────────────────────

class OrdersScreen extends ConsumerWidget {
  const OrdersScreen({super.key});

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

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ordersState = ref.watch(ordersProvider);
    final notifier = ref.read(ordersProvider.notifier);

    if (ordersState.selectedOrder == null) {
      return Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                _FilterChip(label: 'All', status: null),
                _FilterChip(label: 'New', status: OrderStatus.pending),
                _FilterChip(label: 'Preparing', status: OrderStatus.accepted),
                _FilterChip(label: 'Ready', status: OrderStatus.ready),
              ],
            ),
          ),
          Expanded(
            child: OrdersListView(
              orders: ordersState.visibleOrders,
              activeFilter: ordersState.activeFilter,
              onOrderTap: notifier.selectOrder,
              statusColor: _statusColor,
            ),
          ),
        ],
      );
    }

    return OrderDetailsView(
      order: ordersState.selectedOrder!,
      onBack: notifier.clearSelection,
      onStatusChange: (newStatus) =>
          notifier.updateOrderStatus(ordersState.selectedOrder!.id, newStatus),
      statusColor: _statusColor,
    );
  }
}

// ── Filter chip (tiny consumer) ───────────────────────────────────────────────

class _FilterChip extends ConsumerWidget {
  final String label;
  final OrderStatus? status;

  const _FilterChip({required this.label, required this.status});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeFilter = ref.watch(ordersProvider).activeFilter;
    final isActive = activeFilter == status;

    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: isActive,
        onSelected: (_) =>
            ref.read(ordersProvider.notifier).setFilter(status),
      ),
    );
  }
}

// ── Orders list ───────────────────────────────────────────────────────────────

class OrdersListView extends StatelessWidget {
  final List<Order> orders;
  final OrderStatus? activeFilter;
  final void Function(Order) onOrderTap;
  final Color Function(OrderStatus) statusColor;

  const OrdersListView({
    super.key,
    required this.orders,
    required this.activeFilter,
    required this.onOrderTap,
    required this.statusColor,
  });

  Widget _statusBadge(OrderStatus status) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: statusColor(status).withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status.name.toUpperCase(),
        style: TextStyle(
          color: statusColor(status),
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _emptyState() {
    final String message;
    switch (activeFilter) {
      case OrderStatus.pending:
        message = "No new orders right now.\nYou're all caught up.";
        break;
      case OrderStatus.accepted:
        message = 'No orders being prepared.';
        break;
      case OrderStatus.ready:
        message = 'No orders ready for pickup.';
        break;
      default:
        message = 'No orders yet.\nOrders will appear here.';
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
                  'Order #${order.id}',
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text('${order.itemCount} items'),
                Text('₹${order.totalAmount}'),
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
    if (orders.isEmpty) return _emptyState();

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

// ── Order details ─────────────────────────────────────────────────────────────

class OrderDetailsView extends StatelessWidget {
  final Order order;
  final VoidCallback onBack;
  final void Function(OrderStatus) onStatusChange;
  final Color Function(OrderStatus) statusColor;

  const OrderDetailsView({
    super.key,
    required this.order,
    required this.onBack,
    required this.onStatusChange,
    required this.statusColor,
  });

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: const TextStyle(fontWeight: FontWeight.w500)),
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
              IconButton(
                  icon: const Icon(Icons.arrow_back), onPressed: onBack),
              Text(
                'Order #${order.id}',
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _infoRow('Items', '${order.itemCount}'),
          _infoRow('Total', '₹${order.totalAmount}'),
          _infoRow('Status', order.status.name.toUpperCase()),
          const SizedBox(height: 24),

          if (order.status == OrderStatus.pending)
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () =>
                        onStatusChange(OrderStatus.rejected),
                    child: const Text('Reject'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () =>
                        onStatusChange(OrderStatus.accepted),
                    child: const Text('Accept'),
                  ),
                ),
              ],
            ),

          if (order.status == OrderStatus.accepted)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => onStatusChange(OrderStatus.ready),
                child: const Text('Mark as Ready'),
              ),
            ),

          if (order.status == OrderStatus.ready)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () =>
                    onStatusChange(OrderStatus.completed),
                child: const Text('Order Picked Up'),
              ),
            ),
        ],
      ),
    );
  }
}