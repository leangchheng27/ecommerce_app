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
  late List<Product> _filterList = [];
  late List<Product> _suggestedList = [];

  void _updateSuggestedProducts() {
    _suggestedList = [];
    if (_searchingTextController.text.isEmpty) {
      _suggestedList = mockProducts;
    } else {
      for (int i = 0; i < mockProducts.length; i++) {
        if (mockProducts[i].name.toLowerCase().contains(
              _searchingTextController.text.toLowerCase(),
            ) ||
            mockProducts[i].description.toLowerCase().contains(
              _searchingTextController.text.toLowerCase(),
            )) {
          _suggestedList.add(mockProducts[i]);
        }
      }
    }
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
              onChanged: (value) {
                _filterList = [];
                setState(() {
                  for (int i = 0; i < mockProducts.length; i++) {
                    if (mockProducts[i].name.toLowerCase().startsWith(
                      value.toLowerCase(),
                    ) || mockProducts[i].description.toLowerCase().contains(
                      value.toLowerCase(),
                    )) {
                      _filterList.add(mockProducts[i]);
                    }
                  }
                  _updateSuggestedProducts();
                });
              },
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
            // Search Results
            _searchingTextController.text.isEmpty
                ? const Center(child: Text('Start typing to search'))
                : _filterList.isEmpty
                    ? Center(
                        child: Text(
                          'No results found for "${_searchingTextController.text}"',
                        ),
                      )
                    : ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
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
            // Suggested Products Section
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Suggested Products',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 8),

            ListView.separated(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: _suggestedList.length,
              separatorBuilder: (context, index) => Divider(),
              itemBuilder: (context, index) {
                final product = _suggestedList[index];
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
