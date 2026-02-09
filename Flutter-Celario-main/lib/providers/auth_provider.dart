import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/api_service.dart';

class AuthProvider extends ChangeNotifier {
  bool _isAuthenticated = false;
  bool _isAuthCheckLoading = true;
  String? _userName;
  String? _userEmail;

  bool get isAuthenticated => _isAuthenticated;
  bool get isAuthCheckLoading => _isAuthCheckLoading;
  String? get userName => _userName;
  String? get userEmail => _userEmail;

  final ApiService _apiService = ApiService();

  Future<void> checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    // Check if token exists
    await _apiService.loadToken();
    final token = prefs.getString('auth_token');
    
    if (token != null) {
      // Ideally verify token with /api/auth/me but for now just trust it
      _isAuthenticated = true;
      _userEmail = prefs.getString('userEmail');
      _userName = prefs.getString('userName');
    } else {
      _isAuthenticated = false;
    }

    _isAuthCheckLoading = false;
    notifyListeners();
  }

  Future<bool> login(String email, String password) async {
    final result = await _apiService.login(email, password);

    if (result['success']) {
      _isAuthenticated = true;
      _userEmail = email;
      
      // Save User Data
      final data = result['data'] ?? result;
      final user = data['user'];
      final token = data['token'];

      if (user != null) {
        _userName = user['name'];
      }
      
      await _apiService.setToken(token);

      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isLoggedIn', true);
      await prefs.setString('userEmail', email);
      if (_userName != null) await prefs.setString('userName', _userName!);

      notifyListeners();
      return true;
    }
    
    return false;
  }

  Future<bool> register(String name, String email, String password) async {
    // Note: API requires phone, passing a dummy phone for now or we need to update UI
    final result = await _apiService.register(name, email, password, "0000000000");

    if (result['success']) {
       // Registration successful, usually returns token/user too, or we login
       // If it returns token, just set it.
       // The doc says it returns token.
      final data = result['data'] ?? result;
      final token = data['token'];
      final user = data['user'];
      
      if (token != null) {
         _isAuthenticated = true;
         _userEmail = email;
         _userName = name;
         await _apiService.setToken(token);
         
         final prefs = await SharedPreferences.getInstance();
         await prefs.setBool('isLoggedIn', true);
         await prefs.setString('userEmail', email);
         await prefs.setString('userName', name);
         
         notifyListeners();
         return true;
      } else {
          // Fallback to login if no token
          return login(email, password);
      }
    }
    return false;
  }

  Future<void> logout() async {
    await _apiService.logout();
    
    _isAuthenticated = false;
    _userEmail = null;
    _userName = null;

    final prefs = await SharedPreferences.getInstance();
    await prefs.clear(); // Clears all prefs, including token

    notifyListeners();
  }
}
