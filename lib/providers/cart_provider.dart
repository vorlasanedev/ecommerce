import 'package:ecommerce/models/cart_item.dart';
import 'package:ecommerce/models/product.dart';
import 'package:flutter/material.dart';

class CartProvider with ChangeNotifier {
  Map<String, CartItem> _items = {};
  Map<String, CartItem> get items => {..._items};

  int get itemCount => _items.length;

  double get totalAmount {
    return _items.values.fold(
      0,
      (sum, item) => sum + item.product.price * item.quantity,
    );
  }

  int get totalQuantity {
    return _items.values.fold(
      0,
      (previouseValue, element) => previouseValue + element.quantity,
    );
  }

  // check product in cart
  bool isIncart(Product product) {
    return _items.containsKey(product.id);
  }

  //add new product to cart if product exist
  void addProductInCart(Product product) {
    if (_items.containsKey(product.id)) {
      // Product exists, increment the quantity
      _items[product.id]!.quantity += 1;
    } else {
      // Product does not exist, add new CartItem
      _items[product.id] = CartItem(product: product, quantity: 1);
    }
    notifyListeners(); // Notify listeners about the change
  }

  static const int maxQuantity = 8;
  void increaseQuantity(Product product) {
    if (_items.containsKey(product.id)) {
      final currentItem = _items[product.id];
      if (currentItem != null && currentItem.quantity < maxQuantity) {
        _items[product.id] = CartItem(
          product: currentItem.product,
          quantity: currentItem.quantity + 1,
        );
        notifyListeners();
      }
    }
  }

  void decreaseQuantity(Product product) {
    if (_items.containsKey(product.id)) {
      final currentItem = _items[product.id];
      if (currentItem != null && currentItem.quantity > 1) {
        _items[product.id] = CartItem(
          product: currentItem.product,
          quantity: currentItem.quantity - 1,
        );
        notifyListeners();
      }
    }
  }

  //remove item cart
  void removeItem(Product product) {
    _items.remove(product.id);
    notifyListeners();
  }
  //clear all cart

  void clearAllCart() {
    _items.clear();
    notifyListeners();
  }
}
