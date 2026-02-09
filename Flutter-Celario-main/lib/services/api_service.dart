import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static const String baseUrl = 'https://ssp-sem-2-production.up.railway.app/api';

  // Singleton instance
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  String? _token;

  Future<void> loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString('auth_token');
  }

  Future<void> setToken(String? token) async {
    _token = token;
    final prefs = await SharedPreferences.getInstance();
    if (token != null) {
      await prefs.setString('auth_token', token);
    } else {
      await prefs.remove('auth_token');
    }
  }

  Map<String, String> _getHeaders() {
    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
    if (_token != null) {
      headers['Authorization'] = 'Bearer $_token';
    }
    return headers;
  }

  // --- Auth ---

  Future<Map<String, dynamic>> login(String email, String password) async {
    final url = Uri.parse('$baseUrl/auth/login');
    try {
      final response = await http.post(
        url,
        headers: _getHeaders(),
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );
      
      return _processResponse(response);
    } catch (e) {
      debugPrint("Login Error: $e");
      return {'success': false, 'message': 'Connection error'};
    }
  }

  Future<Map<String, dynamic>> register(String name, String email, String password, String phone) async {
    final url = Uri.parse('$baseUrl/auth/register');
    try {
      final response = await http.post(
        url,
        headers: _getHeaders(),
        body: jsonEncode({
          'name': name,
          'email': email,
          'password': password,
          'password_confirmation': password,
          'phone': phone,
          'role': 'Customer', // Default role
        }),
      );

      return _processResponse(response);
    } catch (e) {
      debugPrint("Register Error: $e");
      return {'success': false, 'message': 'Connection error'};
    }
  }
  
  Future<void> logout() async {
     final url = Uri.parse('$baseUrl/auth/logout');
     try {
       await http.post(url, headers: _getHeaders());
     } catch (e) {
       // Ignore logout errors
     }
     await setToken(null);
  }

  // --- Products ---

  Future<Map<String, dynamic>> getProducts() async {
    final url = Uri.parse('$baseUrl/products');
    try {
      final response = await http.get(url, headers: _getHeaders());
      return _processResponse(response);
    } catch (e) {
      debugPrint("Get Products Error: $e");
      return {'success': false, 'message': 'Connection error'};
    }
  }

  // --- Helper ---

  Map<String, dynamic> _processResponse(http.Response response) {
    try {
      final body = jsonDecode(response.body);
      if (response.statusCode >= 200 && response.statusCode < 300) {
         // Some APIs return directly the data, others wrap in success/data
         if (body is Map<String, dynamic>) {
           // Check if it follows the documented format
           if (body.containsKey('success') && body['success'] == true) {
             return body;
           }
           // Fallback if success is missing but strictly 200 OK
           // Assuming body IS the data if no wrapper
           return {'success': true, 'data': body};
         }
         return {'success': true, 'data': body};
      } else {
        return {
          'success': false, 
          'message': body['message'] ?? 'Error ${response.statusCode}',
          'errors': body['errors']
        };
      }
    } catch (e) {
      return {'success': false, 'message': 'Failed to parse server response'};
    }
  }
}
