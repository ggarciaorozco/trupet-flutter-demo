import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/mock_data.dart';
import '../models/product.dart';

class StorageService {
  static const _cartKey = 'trupet_cart_v1';
  static const _ordersKey = 'trupet_orders_v1';

  Future<List<CartItem>> loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_cartKey);
    if (raw == null || raw.isEmpty) return [];

    final List<dynamic> decoded = jsonDecode(raw) as List<dynamic>;
    final items = <CartItem>[];
    for (final entry in decoded) {
      final map = entry as Map<String, dynamic>;
      final product = findProductById(map['productId'] as String);
      if (product != null) {
        items.add(CartItem(
          product: product,
          quantity: (map['quantity'] as num).toInt(),
          isSubscription: map['isSubscription'] == true,
          inPack: map['inPack'] == true,
        ));
      }
    }
    return items;
  }

  Future<void> saveCart(List<CartItem> cart) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(cart.map((e) => e.toJson()).toList());
    await prefs.setString(_cartKey, encoded);
  }

  Future<List<PastOrder>> loadOrders() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_ordersKey);
    if (raw == null || raw.isEmpty) {
      return List<PastOrder>.from(kDefaultPastOrders);
    }

    final List<dynamic> decoded = jsonDecode(raw) as List<dynamic>;
    final orders = <PastOrder>[];
    for (final entry in decoded) {
      final map = entry as Map<String, dynamic>;
      final rawItems = map['items'] as List<dynamic>;
      final items = <CartItem>[];
      for (final itemEntry in rawItems) {
        final itemMap = itemEntry as Map<String, dynamic>;
        final product = findProductById(itemMap['productId'] as String);
        if (product != null) {
          items.add(CartItem(
            product: product,
            quantity: (itemMap['quantity'] as num).toInt(),
            isSubscription: itemMap['isSubscription'] == true,
            inPack: itemMap['inPack'] == true,
          ));
        }
      }
      if (items.isNotEmpty) {
        orders.add(PastOrder(
          id: map['id'] as String,
          date: map['date'] as String,
          frequency: (map['frequency'] as String?) ?? 'Cada 30 días',
          status: map['status'] as String,
          items: items,
        ));
      }
    }
    return orders.isEmpty ? List<PastOrder>.from(kDefaultPastOrders) : orders;
  }

  Future<void> saveOrders(List<PastOrder> orders) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(orders.map((e) => e.toJson()).toList());
    await prefs.setString(_ordersKey, encoded);
  }
}