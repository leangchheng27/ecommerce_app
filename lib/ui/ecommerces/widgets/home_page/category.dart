import 'package:flutter/material.dart';
import '../../../../../data/ecommerce.dart';
import '../../../../../models/ecommerce.dart';
import '../../../screens/categoryDetail_screen.dart';

class CategoryCard extends StatelessWidget {
  final Category category;

  const CategoryCard({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => CategoryDetail(initialCategory: category.name)),
          );
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: category.color.withOpacity(0.25),
            borderRadius: BorderRadius.circular(30),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 16,
                backgroundColor: category.color.withOpacity(0.4),
                child: Image.asset(
                  category.iconUrl,
                  width: 22,
                  height: 22,
                  fit: BoxFit.contain,
                ),
              ),

              const SizedBox(width: 8),
              
              Text(
                category.name,
                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CategoryList extends StatelessWidget {
  const CategoryList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(  
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'All Categories',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const CategoryDetail()));
              },
              child: const Text('See All >'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        
        SizedBox(
          height: 60,
          width: double.infinity,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: mockCategories.length,
            itemBuilder: (ctx, index) {
              return CategoryCard(category: mockCategories[index]);
            },
          ),
        ),
      ],
    );
  }
}
