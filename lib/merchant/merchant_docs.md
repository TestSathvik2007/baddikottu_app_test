# Merchant Module (Flutter)

## What This Module Does

This module contains the complete merchant-side frontend of the app.

It allows merchants to:

- Login
- View dashboard (home screen)
- Manage inventory
- View and filter orders
- View order details
- Access QR screen

This module handles UI and frontend logic only.


---

## Entry Point

- `main_merchant.dart` → Entry point for merchant app flow.


---

## Folder Structure Overview

lib/merchant/

- `merchant_home_screen.dart`  
  → Main dashboard screen for merchants.

---

### auth/

- `login_screen.dart`  
  → Handles merchant login UI and login logic.

---

### inventory/

#### models/
- `inventory_item.dart`  
  → Data model representing an inventory item.

#### screens/
- `inventory_screen.dart`  
  → UI for viewing and managing inventory items.

---

### orders/

- `order_model.dart`  
  → Data model representing an order.

- `orders_screen.dart`  
  → Displays list of orders and handles filtering logic.

- `order_details_screen.dart`  
  → Shows detailed information about a selected order.

---

### qr/

- `qr_screen.dart`  
  → Displays merchant QR UI.


---

## Rules / Assumptions

- Orders and inventory data are assumed to be provided by backend.
- Filtering is handled on the frontend using available data.
- Order statuses must match backend status values.
- Navigation between screens uses standard Flutter routing.
- Models must be updated if backend response structure changes.


---

## Things a New Developer Should Know

- Order filtering logic exists inside `orders_screen.dart`.
- If a new order status is added in backend, filter logic must be updated.
- `order_model.dart` and `inventory_item.dart` must match backend JSON structure.
- QR screen currently handles UI only.
- Any change in backend response requires updating the corresponding model.
- Merchant flow is separate from customer flow (`main_customer.dart`).
