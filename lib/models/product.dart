import 'package:flutter/material.dart';

enum PetCategory { all, dog, cat }

class Review {
  final String id;
  final String author;
  final int rating;
  final String comment;
  final String date;

  const Review({
    required this.id,
    required this.author,
    required this.rating,
    required this.comment,
    required this.date,
  });
}

class Product {
  final String id;
  final String name;
  final String presentation;
  final String proteinTag;
  final PetCategory category;
  final double price;
  final double? originalPrice;
  final int accentColorValue;
  final String description;
  final List<Review> reviews;

  const Product({
    required this.id,
    required this.name,
    required this.presentation,
    required this.proteinTag,
    required this.category,
    required this.price,
    this.originalPrice,
    required this.accentColorValue,
    required this.description,
    required this.reviews,
  });

  Color get accentColor => Color(accentColorValue);

  double get averageRating {
    if (reviews.isEmpty) return 0.0;
    final total = reviews.fold<int>(0, (sum, r) => sum + r.rating);
    return total / reviews.length;
  }
}

class CartItem {
  final Product product;
  int quantity;
  bool isSubscription;
  final bool inPack;

  CartItem({
    required this.product,
    this.quantity = 1,
    this.isSubscription = false,
    this.inPack = false,
  });

  double get unitPrice =>
      product.price * (inPack ? 0.8 : isSubscription ? 0.85 : 1);

  double get subtotal => unitPrice * quantity;

  Map<String, dynamic> toJson() => {
        'productId': product.id,
        'quantity': quantity,
        'isSubscription': isSubscription,
        'inPack': inPack,
      };
}

class PastOrder {
  final String id;
  final String date;
  final String frequency;
  final List<CartItem> items;
  final String status;

  const PastOrder({
    required this.id,
    required this.date,
    required this.frequency,
    required this.items,
    required this.status,
  });

  double get total => items.fold(0, (sum, item) => sum + item.subtotal);

  Map<String, dynamic> toJson() => {
        'id': id,
        'date': date,
        'frequency': frequency,
        'status': status,
        'items': items.map((i) => i.toJson()).toList(),
      };
}