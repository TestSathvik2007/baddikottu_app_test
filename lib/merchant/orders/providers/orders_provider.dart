import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../order_model.dart';

// ---------------------------------------------------------------------------
// State
// ---------------------------------------------------------------------------

class OrdersState {
  final List<Order> orders;
  final Order? selectedOrder;
  final OrderStatus? activeFilter;

  const OrdersState({
    required this.orders,
    this.selectedOrder,
    this.activeFilter = OrderStatus.pending,
  });

  List<Order> get visibleOrders => activeFilter == null
      ? orders
      : orders.where((o) => o.status == activeFilter).toList();

  OrdersState copyWith({
    List<Order>? orders,
    // Use a sentinel to allow explicitly setting selectedOrder to null.
    Object? selectedOrder = _keep,
    Object? activeFilter = _keep,
  }) {
    return OrdersState(
      orders: orders ?? this.orders,
      selectedOrder: identical(selectedOrder, _keep)
          ? this.selectedOrder
          : selectedOrder as Order?,
      activeFilter: identical(activeFilter, _keep)
          ? this.activeFilter
          : activeFilter as OrderStatus?,
    );
  }
}

const _keep = Object();

// ---------------------------------------------------------------------------
// Notifier
// ---------------------------------------------------------------------------

class OrdersNotifier extends StateNotifier<OrdersState> {
  OrdersNotifier()
      : super(OrdersState(
          orders: [
            Order(
                id: 'A102',
                itemCount: 3,
                totalAmount: 120,
                status: OrderStatus.pending),
            Order(
                id: 'A103',
                itemCount: 5,
                totalAmount: 260,
                status: OrderStatus.ready),
            Order(
                id: 'A104',
                itemCount: 2,
                totalAmount: 80,
                status: OrderStatus.completed),
          ],
        ));

  void selectOrder(Order order) {
    state = state.copyWith(selectedOrder: order);
  }

  void clearSelection() {
    state = state.copyWith(selectedOrder: null);
  }

  void setFilter(OrderStatus? filter) {
    state = state.copyWith(activeFilter: filter);
  }

  void updateOrderStatus(String orderId, OrderStatus newStatus) {
    final updatedOrders = state.orders.map((o) {
      if (o.id != orderId) return o;
      return Order(
        id: o.id,
        itemCount: o.itemCount,
        totalAmount: o.totalAmount,
        status: newStatus,
      );
    }).toList();

    // Keep selectedOrder in sync.
    final updatedSelected = state.selectedOrder?.id == orderId
        ? updatedOrders.firstWhere((o) => o.id == orderId)
        : state.selectedOrder;

    state = state.copyWith(
      orders: updatedOrders,
      selectedOrder: updatedSelected,
    );
  }
}

// ---------------------------------------------------------------------------
// Provider
// ---------------------------------------------------------------------------

final ordersProvider =
    StateNotifierProvider<OrdersNotifier, OrdersState>(
  (ref) => OrdersNotifier(),
);