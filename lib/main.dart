import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'ui/screens/splash_screen.dart';
import 'data/repositories/cart_json_repository.dart';
import 'data/repositories/order_json_repository.dart';
import 'data/ecommerce.dart';
import 'models/ecommerce.dart';

void main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);  // Splash Screen
  
  // Load cart and orders data from file
  await _loadCartData();
  await _loadOrdersData();
  
  runApp(const MyApp());
}

Future<void> _loadCartData() async {
  try {
    final savedCart = await CartJsonRepository.loadCartFromFile();
    
    cartItems.clear();
    if (savedCart['cartItems'] is List) {
      cartItems.addAll(List<Product>.from(savedCart['cartItems'] ?? []));
    }
    
    cartQuantities.clear();
    if (savedCart['cartQuantities'] is Map) {
      cartQuantities.addAll(Map<String, int>.from(savedCart['cartQuantities'] ?? {}));
    }
    
    cartSpecialSets.clear();
    if (savedCart['cartSpecialSets'] is List) {
      cartSpecialSets.addAll(List<Map<String, dynamic>>.from(savedCart['cartSpecialSets'] ?? []));
    }
    
    print('Cart data loaded successfully');
  } catch (e) {
    print('Error loading cart data: $e');
  }
}

Future<void> _loadOrdersData() async {
  try {
    final savedOrders = await OrderJsonRepository.loadOrdersFromFile();
    
    mockOrders.clear();
    mockOrders.addAll(savedOrders);
    
    print('Orders loaded successfully: ${mockOrders.length} orders');
  } catch (e) {
    print('Error loading orders data: $e');
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Restaurant App',
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
    );
  }
}