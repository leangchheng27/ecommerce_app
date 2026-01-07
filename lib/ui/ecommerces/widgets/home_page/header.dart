import 'package:flutter/material.dart';

class Header extends StatelessWidget {
  final VoidCallback? onMenuPressed;
  final VoidCallback? onCartPressed;
  final VoidCallback? onOrderPressed;

  const Header({
    super.key,
    this.onMenuPressed,
    this.onCartPressed,
    this.onOrderPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Image(
            image: AssetImage('assets/ecommerce_logo.png'), 
            width: 90, 
            height: 90
          ),

          Spacer(),
          
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            iconSize: 30,
            onPressed: onCartPressed,
            color: Colors.black,
          ),
          IconButton(
            icon: const Icon(Icons.history),
            iconSize: 30,
            onPressed: onOrderPressed,
            color: Colors.black,
          ),
        ],
      ),
    );
  }
}
