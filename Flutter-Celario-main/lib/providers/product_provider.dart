import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/api_service.dart';
import '../models/my_product.dart'; // To fallback to static if API fails or is empty

class ProductProvider extends ChangeNotifier {
  List<Product> _products = [];
  bool _isLoading = false;
  String? _error;

  List<Product> get products => _products;
  bool get isLoading => _isLoading;
  String? get error => _error;

  final ApiService _apiService = ApiService();

  Future<void> fetchProducts() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final result = await _apiService.getProducts();
      
      if (result['success'] == true) {
        final data = result['data'];
        List<dynamic> list = [];
        
        if (data is List) {
          list = data;
        } else if (data is Map && data['data'] is List) {
          // Pagination structure
          list = data['data'];
        }

        if (list.isNotEmpty) {
           _products = list.map((json) => Product.fromJson(json)).toList();
        } else {
           // Fallback to local data if API returns empty (for demo purposes)
           // Or just empty list. Let's keep it empty or user might be confused.
           // Actually, for "Assignment Brief" demonstrating API is key.
           _products = [];
        }
      } else {
        _error = result['message'] ?? 'Failed to load products';
      }
    } catch (e) {
      _error = e.toString();
       // Fallback for safety? No, show error.
    } finally {
      if (_products.isEmpty && _error != null) {
          // Optional: Load fallback data so app isn't empty on error
          // _products = MyProduct.allProducts;
      }
      _isLoading = false;
      notifyListeners();
    }
  }
}
