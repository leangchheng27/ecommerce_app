import 'dart:collection';
import 'package:flutter/material.dart';

enum ProductCategory {
  pizzas('Pizzas'),
  burgers('Burgers'),
  steaks('Steaks'),
  drinks('Drinks'),
  sandwiches('Sandwiches'),
  desserts('Desserts'),
  chinese('Chinese');
  
  final String displayName;
  const ProductCategory(this.displayName);
}

enum CategoryType {
  all('All', const Color(0xFF2196F3)),
  drinks('Drinks', const Color(0xFF2196F3)),
  fastFood('Fast Food', const Color(0xFFF44336)),
  desserts('Desserts', const Color(0xFFE91E63)),
  chineseFood('Chinese Food', const Color(0xFFFF5722));
  
  final String displayName;
  final Color color;
  const CategoryType(this.displayName, this.color);
}


class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final ProductCategory category;
  final int rating;
  final String preparationTime;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
    required this.imageUrl,
    required this.category,
    required this.rating,
    required this.preparationTime,
  });
}

class Category {
  final String id;
  final CategoryType categoryType;
  final String iconUrl;
  final UnmodifiableListView<Product> products;  //With UnmodifiableListView, the list is truly immutable — preventing accidental/intentional data mutations

  Category({required this.id, required this.categoryType, required this.iconUrl, required this.products});
  
  // Derived properties - always in sync with CategoryType
  String get name => categoryType.displayName;
  Color get color => categoryType.color;
}

class CartItem {
  final String id;
  final Product product;
  final int quantity;
  final double totalPrice;
  final String? setName; 
  final int? setQuantity; 

  CartItem({required this.id, required this.product, required this.quantity, required this.totalPrice, this.setName, this.setQuantity});  
}

class Order {
  final String id;
  final List<CartItem> items;
  final double totalAmount;
  final DateTime orderDate;

  Order({required this.id, required this.items, required this.totalAmount, required this.orderDate});
}

class SpecialSet {
  final String id;
  final String name;
  final String description;
  final double price;
  final double originalPrice;
  final String imageUrl;
  final List<String> productIds; 
  final int discountPercentage;
  final int rating;

  SpecialSet({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.originalPrice,
    required this.imageUrl,
    required this.productIds,
    required this.discountPercentage,
    required this.rating,
  });
}