[//]: # (# food_ordering)

[//]: # ()
[//]: # (A new Flutter project.)

[//]: # ()
[//]: # (## Getting Started)

[//]: # ()
[//]: # (This project is a starting point for a Flutter application.)

[//]: # ()
[//]: # (A few resources to get you started if this is your first Flutter project:)

[//]: # ()
[//]: # (- [Lab: Write your first Flutter app]&#40;https://docs.flutter.dev/get-started/codelab&#41;)

[//]: # (- [Cookbook: Useful Flutter samples]&#40;https://docs.flutter.dev/cookbook&#41;)

[//]: # ()
[//]: # (For help getting started with Flutter development, view the)

[//]: # ([online documentation]&#40;https://docs.flutter.dev/&#41;, which offers tutorials,)

[//]: # (samples, guidance on mobile development, and a full API reference.)


# 🍔 Food Ordering App

A clean and modular Flutter application that demonstrates a **realistic food ordering workflow**, built with **BLoC architecture**, mock data, and unit tests — as per the internship assignment guidelines.

![Order Confirmation](assets/screenshot/order.png)

---

## 🚀 Features

- 🧾 **Menu Page** – List of food items with name and price
- ➕ **Add to Cart** – Add items to cart from the menu
- 🛒 **Cart Page** – View selected items, remove items, see total amount
- 🧹 **Clear Cart** – Clear all cart items in one tap
- ✅ **Order Confirmation** – Simple checkout with feedback UI
- 💡 **Dark Theme UI** – Neat and visually pleasing black-orange aesthetic
- 🔁 **Error Handling** – Handles empty cart, state errors gracefully
- 🧪 **Unit Testing** – Written using `bloc_test` and `flutter_test`

---

## 📱 App Screenshots

| Menu Page | Cart Page | Order Confirmation |
|-----------|-----------|--------------------|
| ![Menu](assets/screenshot/menu.png) | ![Cart](assets/screenshot/cart.png) | ![Order](assets/screenshot/order.png) |

---

## 📦 Tech Stack

- **Flutter** (3.8.1)
- **BLoC** – Business Logic Component (state management)
- **Equatable** – For value-based state comparison
- **bloc_test** – For testing Bloc logic
- **SOLID Principles** – Modular, testable architecture

---

## 🧱 Folder Structure

lib/
├── domain/
│   └── entities/
│       └── menu_item.dart
├── data/
│   └── mock/
│       └── menu_items.dart
├── presentation/
│   ├── blocs/
│   │   └── cart/
│   │       ├── cart_bloc.dart
│   │       ├── cart_event.dart
│   │       └── cart_state.dart
│   └── screens/
│       ├── menu/
│       │   └── menu_page.dart
│       └── cart/
│           └── cart_page.dart
└── main.dart
test/
└── blocs/ 

---

## 🧪 Unit Tests

Run tests using:

```bash
flutter test test/blocs/cart/cart_bloc_test.dart

Tests cover:
	•	✅ Adding item to cart
	•	✅ Removing item from cart
	•	✅ Clearing cart

  