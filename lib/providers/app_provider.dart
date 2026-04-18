import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/product.dart';
import '../data/dummy_data.dart' as dummy;

class AppProvider extends ChangeNotifier {
  List<Product> _products = dummy.products;

  Map<Product, int> _cart = {};
  List<Product> _wishlist = [];

  String _searchQuery = "";

  // 👤 USER DATA
  String? userName;
  String? userEmail;
  bool isLoggedIn = false;

  // 🌙 DARK MODE
  bool isDark = false;

  // -------------------------------
  // ✅ ALL PRODUCTS
  List<Product> get allProducts => _products;

  // ⭐ TOP PICKS
  List<Product> get topProducts {
    return _products.where((p) {
      return p.isFeatured == true;
    }).toList();
  }

  // 📂 CATEGORY
  List<Product> getProductsByCategory(String category) {
    if (category.toLowerCase() == "all") return _products;

    return _products.where((p) {
      return p.category.toLowerCase().trim() ==
          category.toLowerCase().trim();
    }).toList();
  }

  // 🔍 SEARCH
  List<Product> searchProducts(String query) {
    if (query.trim().isEmpty) return [];

    final q = query.toLowerCase().trim();

    return _products.where((p) {
      return p.name.toLowerCase().contains(q) ||
          p.category.toLowerCase().contains(q);
    }).toList();
  }

  // -------------------------------
  // CART + WISHLIST
  Map<Product, int> get cart => _cart;
  List<Product> get wishlist => _wishlist;

  // -------------------------------
  // LOGIN
  Future<void> login(String name, String email) async {
    userName = name;
    userEmail = email;
    isLoggedIn = true;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("name", name);
    await prefs.setString("email", email);
    await prefs.setBool("loggedIn", true);

    notifyListeners();
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    userName = null;
    userEmail = null;
    isLoggedIn = false;

    notifyListeners();
  }

  Future<void> loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    userName = prefs.getString("name");
    userEmail = prefs.getString("email");
    isLoggedIn = prefs.getBool("loggedIn") ?? false;

    notifyListeners();
  }

  // -------------------------------
  // 🛒 CART ACTIONS

  void addToCart(Product product) {
    if (_cart.containsKey(product)) {
      _cart[product] = _cart[product]! + 1;
    } else {
      _cart[product] = 1;
    }
    notifyListeners();
  }

  // 🔥 NEW: REMOVE ITEM
  void removeFromCart(Product product) {
    if (_cart.containsKey(product)) {
      if (_cart[product]! > 1) {
        _cart[product] = _cart[product]! - 1;
      } else {
        _cart.remove(product);
      }
      notifyListeners();
    }
  }

  // 🔥 NEW: CLEAR CART (IMPORTANT FIX)
  void clearCart() {
    _cart.clear();
    notifyListeners(); // 👉 THIS refreshes Home automatically
  }

  // -------------------------------
  // ❤️ WISHLIST
  void toggleWishlist(Product product) {
    if (_wishlist.contains(product)) {
      _wishlist.remove(product);
    } else {
      _wishlist.add(product);
    }
    notifyListeners();
  }

  // -------------------------------
  // SEARCH
  void updateSearch(String value) {
    _searchQuery = value;
    notifyListeners();
  }

  // -------------------------------
  // 💰 TOTAL PRICE
  double get totalPrice {
    double total = 0;
    _cart.forEach((product, qty) {
      total += product.price * qty;
    });
    return total;
  }

  // -------------------------------
  // 🌙 THEME
  void toggleTheme() {
    isDark = !isDark;
    notifyListeners();
  }
}