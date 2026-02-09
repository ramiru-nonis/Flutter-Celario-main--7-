import 'package:flutter/material.dart';
import '../models/product.dart';

class CartProvider extends ChangeNotifier {
  final List<Product> _cart = [];

  List<Product> get cart => List.unmodifiable(_cart);

  int get cartCount => _cart.length;

  double get totalPrice {
    double total = 0.0;
    for (var element in _cart) {
      total += element.price * element.quantity;
    }
    return total;
  }

  void toggleProduct(Product product) {
    final existingIndex = _cart.indexWhere((item) => item.id == product.id);

    if (existingIndex >= 0) {
      _cart[existingIndex].quantity++;
    } else {
      final newProduct = Product(
        id: product.id,
        name: product.name,
        description: product.description,
        price: product.price,
        image: product.image,
        category: product.category,
        quantity: 1,
      );
      _cart.add(newProduct);
    }
    notifyListeners();
  }

  void incrementQuantity(int index) {
    if (index >= 0 && index < _cart.length) {
      _cart[index].quantity++;
      notifyListeners();
    }
  }

  void decrementQuantity(int index) {
    if (index >= 0 && index < _cart.length) {
      if (_cart[index].quantity > 1) {
        _cart[index].quantity--;
      } else {
        _cart.removeAt(index);
      }
      notifyListeners();
    }
  }

  void clear() {
    _cart.clear();
    notifyListeners();
  }
}
