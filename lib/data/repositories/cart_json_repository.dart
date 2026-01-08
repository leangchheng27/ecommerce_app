import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../../models/ecommerce.dart';
import '../ecommerce.dart';

class CartJsonRepository {
  /// Get the path to the cart JSON file in the documents directory
  static Future<File> _getCartFile() async {
    final directory = await getApplicationDocumentsDirectory();
    return File('${directory.path}/cart.json');
  }

  /// Load cart data from JSON file
  static Future<Map<String, dynamic>> loadCartFromFile() async {
    try {
      final file = await _getCartFile();
      
      if (!await file.exists()) {
        // If file doesn't exist, return empty cart
        return {
          'cartItems': [],
          'cartQuantities': {},
          'cartSpecialSets': [],
        };
      }

      final jsonString = await file.readAsString();
      if (jsonString.isEmpty) {
        return {
          'cartItems': [],
          'cartQuantities': {},
          'cartSpecialSets': [],
        };
      }

      final json = jsonDecode(jsonString) as Map<String, dynamic>;

      // Parse cartItems - convert back to Product objects
      List<Product> cartItemsList = [];
      if (json['cartItems'] is List) {
        for (var productId in json['cartItems']) {
          try {
            final product = mockProducts.firstWhere((p) => p.id == productId);
            cartItemsList.add(product);
          } catch (e) {
            // Product no longer exists, skip it
            print('Product $productId not found');
            continue;
          }
        }
      }

      // Parse cartQuantities
      Map<String, int> quantities = {};
      if (json['cartQuantities'] is Map) {
        (json['cartQuantities'] as Map).forEach((key, value) {
          try {
            quantities[key] = int.parse(value.toString());
          } catch (e) {
            print('Error parsing quantity for $key');
          }
        });
      }

      // Parse cartSpecialSets
      List<Map<String, dynamic>> specialSetsCart = [];
      if (json['cartSpecialSets'] is List) {
        for (var setData in json['cartSpecialSets']) {
          if (setData is Map) {
            try {
              final setId = setData['id'];
              final quantity = setData['quantity'] ?? 1;
              
              // Find the full SpecialSet object from specialSets
              final specialSet = specialSets.firstWhere(
                (s) => s.id == setId,
                orElse: () => specialSets.first,
              );
              
              specialSetsCart.add({
                'id': setId,
                'set': specialSet,
                'quantity': quantity,
              });
            } catch (e) {
              print('Error loading special set: $e');
            }
          }
        }
      }

      return {
        'cartItems': cartItemsList,
        'cartQuantities': quantities,
        'cartSpecialSets': specialSetsCart,
      };
    } catch (e) {
      print('Error loading cart: $e');
      return {
        'cartItems': [],
        'cartQuantities': {},
        'cartSpecialSets': [],
      };
    }
  }

  /// Save cart data to JSON file
  static Future<void> saveCartToFile() async {
    try {
      final file = await _getCartFile();

      // Convert special sets to JSON-serializable format (without the full object)
      final serializedSets = cartSpecialSets.map((setItem) {
        return {
          'id': setItem['id'],
          'quantity': setItem['quantity'],
        };
      }).toList();

      // Convert cart data to JSON-serializable format
      final cartData = {
        'cartItems': cartItems.map((p) => p.id).toList(),
        'cartQuantities': cartQuantities,
        'cartSpecialSets': serializedSets,
      };

      final jsonString = jsonEncode(cartData);
      await file.writeAsString(jsonString);
      print('Cart saved to file');
    } catch (e) {
      print('Error saving cart: $e');
    }
  }

  /// Clear cart file
  static Future<void> clearCartFile() async {
    try {
      final file = await _getCartFile();
      if (await file.exists()) {
        await file.delete();
        print('Cart file cleared');
      }
    } catch (e) {
      print('Error clearing cart: $e');
    }
  }
}
