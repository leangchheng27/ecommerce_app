import 'package:flutter/material.dart';
import 'search_screen.dart';
import 'productDetail_screen.dart';
import '../../data/ecommerce.dart';
import '../../models/ecommerce.dart';
import '../../data/repositories/cart_json_repository.dart';

/// Product filtering utility - Maps CategoryType selections to filtered product lists
List<Product> getProductsByCategory(CategoryType category) {
  switch (category) {
    case CategoryType.all:
      return mockProducts;
    case CategoryType.drinks:
      return mockProducts.where((p) => p.category == ProductCategory.drinks).toList();
    case CategoryType.fastFood:
      return mockProducts.where((p) => p.category == ProductCategory.pizzas || p.category == ProductCategory.burgers || p.category == ProductCategory.steaks || p.category == ProductCategory.sandwiches).toList();
    case CategoryType.desserts:
      return mockProducts.where((p) => p.category == ProductCategory.desserts).toList();
    case CategoryType.chineseFood:
      return mockProducts.where((p) => p.category == ProductCategory.chinese).toList();
  }
}

class CategoryDetail extends StatefulWidget {
  final String? initialCategory;
  
  const CategoryDetail({super.key, this.initialCategory});

  @override
  State<CategoryDetail> createState() => _CategoryDetailState();
}

class _CategoryDetailState extends State<CategoryDetail> {
  late CategoryType _selectedCategory;
  
  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.initialCategory != null
        ? CategoryType.values.firstWhere((e) => e.displayName == widget.initialCategory)
        : CategoryType.all;
  }

  @override
  Widget build(BuildContext context) {
    final filteredProducts = getProductsByCategory(_selectedCategory);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: false,
        title: DropdownButton<CategoryType>(
          value: _selectedCategory,
          items: CategoryType.values.map((category) => 
            DropdownMenuItem(value: category, child: Text(category.displayName)),
          ).toList(),
          onChanged: (value) {
            setState(() {
              _selectedCategory = value!;
            });
          },
          icon: const Icon(Icons.arrow_drop_down),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            iconSize: 30,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SearchBox()),
              );
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 0.6, // 160 / 180
          ),
          itemCount: filteredProducts.length,
          itemBuilder: (context, index) {
            final product = filteredProducts[index];
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProductDetailScreen(product: product),
                  ),
                );
              },
              child: Card(
                elevation: 4,
                color: Colors.grey[100],
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(25),
                        child: Container(
                          width: double.infinity,
                          height: 100,
                          color: Colors.grey[100],
                          child: product.imageUrl.isNotEmpty
                              ? Image.asset(product.imageUrl, fit: BoxFit.cover)
                              : null,
                        ),
                      ),

                      const SizedBox(height: 12),

                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          product.name,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          product.description,
                          style: TextStyle(color: Colors.grey[700]),
                        ),
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          '\$${product.price}',
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      Align(
                        alignment: Alignment.bottomRight,
                        child: Container(
                          width: 30,
                          height: 30,
                          decoration: BoxDecoration(
                            color: Colors.blue,
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            onPressed: () async {
                              setState(() {
                                // Check if product already in cart
                                bool exists = cartItems.any((p) => p.id == product.id);
                                if (exists) {
                                  // Item already in cart - increase quantity
                                  cartQuantities[product.id] = (cartQuantities[product.id] ?? 1) + 1;
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('${product.name} added to cart'),
                                      duration: Duration(milliseconds: 800),
                                    ),
                                  );
                                } else {
                                  // New item - add to cart
                                  cartItems.add(product);
                                  cartQuantities[product.id] = 1;
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('${product.name} added to cart'),
                                      duration: Duration(milliseconds: 800),
                                    ),
                                  );
                                }
                              });
                              // Save cart to file
                              await CartJsonRepository.saveCartToFile();
                            },
                            icon: const Icon(Icons.add, color: Colors.white),
                            iconSize: 15,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
