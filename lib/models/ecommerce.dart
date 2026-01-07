import 'dart:collection';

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

enum UICategory {
  all('All'),
  drinks('Drinks'),
  fastFood('Fast Food'),
  desserts('Desserts'),
  chineseFood('Chinese Food');
  
  final String displayName;
  const UICategory(this.displayName);
}


class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final ProductCategory category;
  final int rating;
  final bool isFavorite;

  Product({required this.id, required this.name, required this.price, required this.description, required this.imageUrl, required this.category, required this.rating, required this.isFavorite });
}

class Category {
  final String id;
  final String name;
  final String iconUrl;
  final UnmodifiableListView<Product> products;  //With UnmodifiableListView, the list is truly immutable — preventing accidental/intentional data mutations

  Category({required this.id, required this.name, required this.iconUrl, required this.products});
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