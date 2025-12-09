import 'package:flutter/material.dart';

class CartProvider extends ChangeNotifier {
  final List<Map<String, dynamic>> _cartItems = [];

  List<Map<String, dynamic>> get cartItems => _cartItems;

  // Tambah item ke keranjang
  void addToCart(Map<String, dynamic> item) {
    final index = _cartItems.indexWhere(
      (cartItem) => cartItem["name"] == item["name"],
    );

    if (index == -1) {
      _cartItems.add({
        "name": item["name"],
        "price": item["price"],
        "qty": 1, 
        "image": item["image"], 
      });
    } else {
      _cartItems[index]["qty"]++;
    }

    notifyListeners();
  }

  // Tambah qty
  void addQty(int index) {
    _cartItems[index]["qty"]++;
    notifyListeners();
  }

  // Kurangi qty
  void reduceQty(int index) {
    if (_cartItems[index]["qty"] > 1) {
      _cartItems[index]["qty"]--;
    } else {
      _cartItems.removeAt(index);
    }
    notifyListeners();
  }

  // Hapus semua
  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }

  // Total harga
  int getTotal() {
    int total = 0;
    for (var item in _cartItems) {
      total += (item["price"] as num).toInt() * (item["qty"] as num).toInt();
    }
    return total;
  }

  // 🔥 TOTAL ITEM UNTUK BADGE (qty, bukan panjang array)
  int get totalItems {
    int total = 0;
    for (var item in _cartItems) {
      total += (item["qty"] as num).toInt();
    }
    return total;
  }
}
