import 'package:flutter_application_1/models/paket_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class CartManager {
  static final CartManager _instance = CartManager._internal();
  factory CartManager() => _instance;
  CartManager._internal();

  static const String _cartKey = 'user_cart';
  List<Paket> _cartItems = [];
  bool _isInitialized = false;

  Future<void> _ensureInitialized() async {
    if (!_isInitialized) {
      await _loadCartFromStorage();
      _isInitialized = true;
    }
  }

  Future<List<Paket>> getCartItems() async {
    await _ensureInitialized();
    return List.from(_cartItems);
  }

  Future<void> _loadCartFromStorage() async {
    try {
      // Add retry mechanism for SharedPreferences
      for (int attempt = 0; attempt < 3; attempt++) {
        try {
          final prefs = await SharedPreferences.getInstance();
          final cartJson = prefs.getString(_cartKey);

          if (cartJson != null) {
            final List<dynamic> decodedJson = json.decode(cartJson);
            _cartItems = decodedJson.map((item) => _mapJsonToPaket(item)).toList();
          }
          break; // Success, exit retry loop
        } catch (e) {
          if (attempt == 2) {
            // Final attempt failed, log and continue with empty cart
            print('Error loading cart after 3 attempts: $e');
            _cartItems = [];
            break;
          }
          // Wait before retry
          await Future.delayed(Duration(milliseconds: 100 * (attempt + 1)));
        }
      }
    } catch (e) {
      print('Unexpected error loading cart: $e');
      _cartItems = [];
    }
  }

  Paket _mapJsonToPaket(Map<String, dynamic> json) {
    return Paket(
      title: json['title'] ?? '',
      speed: json['speed'] ?? '',
      price: json['price'] ?? '',
      activePeriod: json['activePeriod'] ?? '1 Bulan',
      description: json['description'] ?? '',
      isPromo: json['isPromo'] ?? false,
    );
  }

  Map<String, dynamic> _mapPaketToJson(Paket paket) {
    return {
      'title': paket.title,
      'speed': paket.speed,
      'price': paket.price,
      'activePeriod': paket.activePeriod,
      'description': paket.description,
      'isPromo': paket.isPromo,
    };
  }

  Future<void> addToCart(Paket paket) async {
    await _ensureInitialized();
    if (!_cartItems.any((item) => item.title == paket.title)) {
      _cartItems.add(paket);
      await _saveCartToStorage();
    }
  }

  Future<void> _saveCartToStorage() async {
    try {
      // Add retry mechanism for SharedPreferences
      for (int attempt = 0; attempt < 3; attempt++) {
        try {
          final prefs = await SharedPreferences.getInstance();
          final cartJson = json.encode(_cartItems.map((paket) => _mapPaketToJson(paket)).toList());
          await prefs.setString(_cartKey, cartJson);
          break; // Success, exit retry loop
        } catch (e) {
          if (attempt == 2) {
            // Final attempt failed
            print('Error saving cart after 3 attempts: $e');
            break;
          }
          // Wait before retry
          await Future.delayed(Duration(milliseconds: 100 * (attempt + 1)));
        }
      }
    } catch (e) {
      print('Unexpected error saving cart: $e');
    }
  }

  Future<void> removeFromCart(Paket paket) async {
    _cartItems.remove(paket);
    await _saveCartToStorage();
  }

  Future<void> clearCart() async {
    await _ensureInitialized();
    _cartItems.clear();

    // Add retry mechanism for SharedPreferences
    for (int attempt = 0; attempt < 3; attempt++) {
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.remove(_cartKey);
        break; // Success, exit retry loop
      } catch (e) {
        if (attempt == 2) {
          // Final attempt failed
          print('Error clearing cart after 3 attempts: $e');
          break;
        }
        // Wait before retry
        await Future.delayed(Duration(milliseconds: 100 * (attempt + 1)));
      }
    }
  }

  int get itemCount {
    if (!_isInitialized) return 0;
    return _cartItems.length;
  }

  Future<bool> isInCart(Paket paket) async {
    await _ensureInitialized();
    return _cartItems.any((item) => item.title == paket.title);
  }
}