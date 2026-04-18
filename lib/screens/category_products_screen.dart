import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../widgets/product_card.dart';
import '../widgets/bakery_background.dart';

class CategoryProductsScreen extends StatelessWidget {
  final String category;

  CategoryProductsScreen({required this.category});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);

    final products = provider.getProductsByCategory(category.toLowerCase());

    return Scaffold(
      appBar: AppBar(
        title: Text(category.toUpperCase()),
        backgroundColor: Colors.brown,
      ),
      body: BakeryBackground(
        child: products.isEmpty
            ? Center(child: Text("No products found ❌"))
            : GridView.builder(
                padding: EdgeInsets.all(10),
                itemCount: products.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.7,
                ),
                itemBuilder: (_, i) {
                  return ProductCard(product: products[i]);
                },
              ),
      ),
    );
  }
}