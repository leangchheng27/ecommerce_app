import 'package:flutter/material.dart';
import '../../data/ecommerce.dart';
import '../../models/ecommerce.dart';
import './productDetail_screen.dart';

class SearchBox extends StatefulWidget {
  const SearchBox({super.key});

  @override
  State<SearchBox> createState() {
    return _SearchBoxState();
  }
}

class _SearchBoxState extends State<SearchBox> {
  final _searchingTextController = TextEditingController();
  List<Product> _filterList = [];

  @override
  void initState() {
    super.initState();
    _filterList = mockProducts; // Show all products initially
  }

  void _filterProducts(String query) {
    setState(() {
      if (query.isEmpty) {
        _filterList = mockProducts;
      } else {
        _filterList = mockProducts.where((product) {
          return product.name.toLowerCase().contains(query.toLowerCase()) ||
                 product.description.toLowerCase().contains(query.toLowerCase());
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Search'),
        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            // Search TextField
            TextField(
              controller: _searchingTextController,
              onChanged: _filterProducts,
              decoration: InputDecoration(
                hintText: 'Search',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
            ),
            const SizedBox(height: 8),
            // Results
            _searchingTextController.text.isEmpty
                ? const SizedBox.shrink()
                : _filterList.isEmpty
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Text(
                            'No results found for "${_searchingTextController.text}"',
                          ),
                        ),
                      )
                    : ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: _filterList.length,
                        itemBuilder: (ctx, index) {
                          final product = _filterList[index];
                          return Center(
                            child: ListTile(
                              leading: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.asset(
                                  product.imageUrl,
                                  width: 80,
                                  height: 55,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              title: Text(product.name),
                              subtitle: Text('\$${product.price.toStringAsFixed(2)}'),
                              trailing: const Icon(Icons.arrow_forward),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ProductDetailScreen(
                                      product: product,
                                    ),
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      ),
            const SizedBox(height: 16),
            // All Products Section
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'All Products',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 8),

            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _filterList.length,
              separatorBuilder: (context, index) => const Divider(),
              itemBuilder: (context, index) {
                final product = _filterList[index];
                return ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      product.imageUrl,
                      width: 80,
                      height: 55,
                      fit: BoxFit.cover,
                    ),
                  ),
                  title: Text(product.name),
                  subtitle: Row(
                    children: [
                      Icon(Icons.star, color: Colors.blue, size: 16),
                      SizedBox(width: 4),
                      Text(product.rating.toString()),
                    ],
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProductDetailScreen(
                          product: product,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _searchingTextController.dispose();
    super.dispose();
  }
}
