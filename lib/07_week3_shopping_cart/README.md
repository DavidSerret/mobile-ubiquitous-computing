# 07 · Week 3 Part 2: Mini Shopping Cart

A one-product cart. The user changes the quantity with the minus and plus buttons, the total updates at once, and Checkout shows the order in a dialog.

## How it works

- `quantity` and `price` are stored in the `State` class
- The minus button only works while `quantity > 0`
- Total = `quantity * price`, shown with `toStringAsFixed(2)`
- Checkout is disabled (`onPressed: null`) when the quantity is 0
- OK closes the dialog and resets the quantity to 0

## Concepts

- `StatefulWidget` and `setState()`
- String interpolation
- Disabling a button with `onPressed: null`
- `Builder` to give `showDialog` a valid context

## Screenshots

**Quantity 0, Checkout disabled**

<img src="img/01_empty_cart.png" width="300">

**Two items, total RM 50.00**

<img src="img/02_two_items.png" width="300">

**Order dialog**

<img src="img/03_order_dialog.png" width="300">

## Run

```bash
flutter run -t lib/07_week3_shopping_cart/main.dart
```
