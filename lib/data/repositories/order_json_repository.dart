import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../../models/ecommerce.dart';
import '../ecommerce.dart';

class OrderJsonRepository {
  /// Get the path to the orders JSON file in the documents directory
  static Future<File> _getOrdersFile() async {
    final directory = await getApplicationDocumentsDirectory();
    return File('${directory.path}/orders.json');
  }

  /// Load orders from JSON file
  static Future<List<Order>> loadOrdersFromFile() async {
    try {
      final file = await _getOrdersFile();
      
      if (!await file.exists()) {
        return [];
      }

      final jsonString = await file.readAsString();
      if (jsonString.isEmpty) {
        return [];
      }

      final json = jsonDecode(jsonString) as List<dynamic>;
      List<Order> orders = [];

      for (var orderData in json) {
        try {
          // Parse cart items
          List<CartItem> items = [];
          if (orderData['items'] is List) {
            for (var itemData in orderData['items']) {
              // Find the product by ID
              final productId = itemData['productId'];
              final product = mockProducts.firstWhere(
                (p) => p.id == productId,
                orElse: () => mockProducts.first,
              );

              items.add(CartItem(
                id: itemData['id'] ?? '',
                product: product,
                quantity: itemData['quantity'] ?? 1,
                totalPrice: (itemData['totalPrice'] ?? 0).toDouble(),
                setName: itemData['setName'],
                setQuantity: itemData['setQuantity'],
              ));
            }
          }

          orders.add(Order(
            id: orderData['id'] ?? '',
            items: items,
            totalAmount: (orderData['totalAmount'] ?? 0).toDouble(),
            orderDate: DateTime.parse(orderData['orderDate']),
          ));
        } catch (e) {
          print('Error parsing order: $e');
          continue;
        }
      }

      return orders;
    } catch (e) {
      print('Error loading orders: $e');
      return [];
    }
  }

  /// Save orders to JSON file
  static Future<void> saveOrdersToFile() async {
    try {
      final file = await _getOrdersFile();

      // Convert orders to JSON-serializable format
      final ordersData = mockOrders.map((order) {
        return {
          'id': order.id,
          'items': order.items.map((item) {
            return {
              'id': item.id,
              'productId': item.product.id,
              'quantity': item.quantity,
              'totalPrice': item.totalPrice,
              'setName': item.setName,
              'setQuantity': item.setQuantity,
            };
          }).toList(),
          'totalAmount': order.totalAmount,
          'orderDate': order.orderDate.toIso8601String(),
        };
      }).toList();

      final jsonString = jsonEncode(ordersData);
      await file.writeAsString(jsonString);
      print('Orders saved to file');
    } catch (e) {
      print('Error saving orders: $e');
    }
  }

  /// Clear orders file
  static Future<void> clearOrdersFile() async {
    try {
      final file = await _getOrdersFile();
      if (await file.exists()) {
        await file.delete();
        print('Orders file cleared');
      }
    } catch (e) {
      print('Error clearing orders: $e');
    }
  }
}
