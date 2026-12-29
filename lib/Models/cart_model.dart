import 'package:flutter/material.dart';

class CartModel extends ChangeNotifier {
  final List<List<dynamic>> _shopItems = [
    ["Carrot", "4.00", "assets/images/Carrot.webp", Colors.orange.shade100],
    ["Corns", "2.50", "assets/images/Corns.jpg", Colors.yellow.shade100],
    ["Lemon", "1.50", "assets/images/Lemon.jpg", Colors.green.shade100],
    ["Potatoes", "3.00", "assets/images/patatoes.webp", Colors.brown.shade100],
    ["Tomato", "2.00", "assets/images/Tomato.jpg", Colors.red.shade100],
  ];
  final List<List<dynamic>> _cartItems = [];

  List<List<dynamic>> get shopItems => _shopItems;
  List<List<dynamic>> get cartItems => _cartItems;

  void addItemToCart(int index) {
    _cartItems.add(_shopItems[index]);
    notifyListeners();
  }

  void removeItemFromCart(int index) {
    _cartItems.removeAt(index);
    notifyListeners();
  }

  String calculateTotal() {
    double totalPrice = 0;
    for (int i = 0; i < _cartItems.length; i++) {
      totalPrice += double.parse(_cartItems[i][1]);
    }
    return totalPrice.toStringAsFixed(2);
  }
  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }
}