import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:uuid/uuid.dart';
import '../../data/ecommerce.dart';
import '../../models/ecommerce.dart';
import '../../data/repositories/cart_json_repository.dart';
import '../../data/repositories/order_json_repository.dart';
import 'order_screen.dart';

class MyCart extends StatefulWidget {
  const MyCart({super.key});

  @override
  State<MyCart> createState() => _MyCartState();
}

class _MyCartState extends State<MyCart> {
  double calculateTotal() {
    double total = 0;
    // Add individual product items
    for (var product in cartItems) {
      int qty = cartQuantities[product.id] ?? 1;
      total += product.price * qty;
    }
    // Add special set items
    for (var setItem in cartSpecialSets) {
      total += setItem['set'].price * setItem['quantity'];
    }
    return total;
  }

  Future<void> _placeOrder() async {
    if (cartItems.isEmpty && cartSpecialSets.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Cart is empty')),
      );
      return;
    }

    // Create CartItem list from cart data
    List<CartItem> orderItems = [];
    const uuid = Uuid();
    
    // Add individual products
    for (var product in cartItems) {
      int qty = cartQuantities[product.id] ?? 1;
      orderItems.add(
        CartItem(
          id: uuid.v4(),
          product: product,
          quantity: qty,
          totalPrice: product.price * qty,
        ),
      );
    }
    
    // Add special sets as special cart items (using first product in set as representative)
    for (var setItem in cartSpecialSets) {
      final specialSet = setItem['set'];
      // Expand each product in the special set
      for (String productId in specialSet.productIds) {
        final product = mockProducts.firstWhere(
          (p) => p.id == productId,
          orElse: () => mockProducts.first,
        );
        
        orderItems.add(
          CartItem(
            id: uuid.v4(),
            product: product,
            quantity: 1, // Each product in set has quantity 1
            totalPrice: product.price * setItem['quantity'], // But totalPrice reflects set quantity
            setName: specialSet.name, // Add set name to indicate it's from a combo
            setQuantity: setItem['quantity'], // Track how many sets were ordered
          ),
        );
      }
    }

    // Create Order
    final newOrder = Order(
      id: uuid.v4(),
      items: orderItems,
      totalAmount: calculateTotal(),
      orderDate: DateTime.now(),
    );

    // Add to mockOrders
    mockOrders.add(newOrder);
    
    // Save orders to file
    await OrderJsonRepository.saveOrdersToFile();

    // Clear cart
    cartItems.clear();
    cartQuantities.clear();
    cartSpecialSets.clear();
    
    // Clear cart file
    await CartJsonRepository.clearCartFile();

    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Order placed successfully!'),
        duration: Duration(seconds: 2),
      ),
    );

    // Navigate to Orders screen
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const MyOrder()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Align(
          alignment: Alignment.topLeft,
          child: Text(
            'My Carts',
            style: TextStyle(
              color: Colors.black,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: (cartItems.isEmpty && cartSpecialSets.isEmpty)
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.shopping_cart_outlined,
                          size: 80,
                          color: Colors.grey[400],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Your cart is empty',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[700],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Add items to get started',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[500],
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: cartItems.length + cartSpecialSets.length,
                    itemBuilder: (context, index) {
                      // Handle special sets first
                      if (index < cartSpecialSets.length) {
                        final setItem = cartSpecialSets[index];
                        final specialSet = setItem['set'];
                        
                        return Slidable(
                          key: Key('set_${setItem['id']}'),
                          endActionPane: ActionPane(
                            motion: const ScrollMotion(),
                            children: [
                              SlidableAction(
                                onPressed: (context) async {
                                  setState(() {
                                    cartSpecialSets.removeAt(index);
                                  });
                                  await CartJsonRepository.saveCartToFile();
                                },
                                backgroundColor: Colors.red,
                                foregroundColor: Colors.white,
                                icon: Icons.delete,
                                label: 'Delete',
                              ),
                            ],
                          ),
                        child: Card(
                          margin: const EdgeInsets.all(8),
                          color: Colors.transparent,
                          elevation: 0,
                          child: Row(
                            children: [
                              // Special Set Image
                              ClipRRect(
                                borderRadius: BorderRadius.circular(25),
                                child: Image.asset(
                                  specialSet.imageUrl,
                                  width: 165,
                                  height: 120,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              // Special Set Details
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      // Row 1: Title with (SET)
                                      Text(
                                        '${specialSet.name} (SET)',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      // Row 2: Items included
                                      Text(
                                        '${specialSet.productIds.length} items included',
                                        style: TextStyle(
                                          color: Colors.grey[600],
                                          fontSize: 12,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      // Row 3: Rating with star
                                      Row(
                                        children: [
                                          Icon(Icons.star, color: Colors.amber, size: 16),
                                          const SizedBox(width: 4),
                                          Text(
                                            specialSet.rating.toString(),
                                            style: TextStyle(
                                              color: Colors.grey[600],
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 8),
                                      // Row 4: Price + Quantity
                                      Row(
                                        children: [
                                          Text(
                                            '\$${specialSet.price}',
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 14,
                                              color: Colors.orange,
                                            ),
                                          ),
                                          const Spacer(),
                                          IconButton(
                                            icon: const Icon(Icons.remove),
                                            onPressed: () async {
                                              setState(() {
                                                if (setItem['quantity'] > 1) {
                                                  setItem['quantity']--;
                                                }
                                              });
                                              await CartJsonRepository.saveCartToFile();
                                            },
                                          ),
                                          Text('${setItem['quantity']}'),
                                          IconButton(
                                            icon: const Icon(Icons.add),
                                            onPressed: () async {
                                              setState(() {
                                                setItem['quantity']++;
                                              });
                                              await CartJsonRepository.saveCartToFile();
                                            },
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        );
                      }
                      
                      // Handle individual products
                      final productIndex = index - cartSpecialSets.length;
                      final product = cartItems[productIndex];
                      return Slidable(
                        key: Key('product_$productIndex'),
                        endActionPane: ActionPane(
                          motion: const ScrollMotion(),
                          children: [
                            SlidableAction(
                              onPressed: (context) async {
                                setState(() {
                                  cartItems.removeAt(productIndex);
                                  cartQuantities.remove(product.id);
                                });
                                await CartJsonRepository.saveCartToFile();
                              },
                              backgroundColor: Colors.red,
                              foregroundColor: Colors.white,
                              icon: Icons.delete,
                              label: 'Delete',
                            ),
                          ],
                        ),
                        child: Card(
                          margin: const EdgeInsets.all(8),
                          color: Colors.transparent,
                          elevation: 0,
                          child: Row(
                            children: [
                              // Product Image
                              ClipRRect(
                                borderRadius: BorderRadius.circular(
                                  25,
                                ), // Adjust radius for more/less curve
                                child: Image.asset(
                                  product.imageUrl,
                                  width: 165,
                                  height: 120,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              // Product Details
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        product.name,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                      ),
                                      Text(
                                        product.description,
                                        style: TextStyle(
                                          color: Colors.grey[600],
                                          fontSize: 12,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Row(
                                        children: [
                                          Icon(Icons.star, color: Colors.amber, size: 16),
                                          const SizedBox(width: 4),
                                          Text(
                                            product.rating.toString(),
                                            style: TextStyle(
                                              color: Colors.grey[600],
                                              fontSize: 12,
                                            ),
                                          ),
                                        ]
                                      ),
                                      const SizedBox(height: 8),
                                      Row(
                                        children: [
                                          Text(
                                            '\$${product.price}',
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 14,
                                              color: Colors.orange,
                                            ),
                                          ),
                                          const Spacer(),
                                          IconButton(
                                            icon: const Icon(Icons.remove),
                                            onPressed: () async {
                                              setState(() {
                                                if ((cartQuantities[product.id] ?? 1) > 1) {
                                                  cartQuantities[product.id] = (cartQuantities[product.id] ?? 1) - 1;
                                                }
                                              });
                                              await CartJsonRepository.saveCartToFile();
                                            },
                                          ),
                                          Text('${cartQuantities[product.id] ?? 1}'),
                                          IconButton(
                                            icon: const Icon(Icons.add),
                                            onPressed: () async {
                                              setState(() {
                                                cartQuantities[product.id] = (cartQuantities[product.id] ?? 1) + 1;
                                              });
                                              await CartJsonRepository.saveCartToFile();
                                            },
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),

          // Order Summary
          if (cartItems.isNotEmpty || cartSpecialSets.isNotEmpty)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(color: Colors.grey[300]!),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'TOTAL',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        '\$${calculateTotal().toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: Colors.orange,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                      ),
                      onPressed: _placeOrder,
                      child: const Text(
                        'PLACE ORDER',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
