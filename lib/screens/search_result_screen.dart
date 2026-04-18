import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import '../widgets/bakery_background.dart'; // ✅ ADD

class SearchResultScreen extends StatelessWidget {
  final List<Product> products;

  SearchResultScreen({required this.products});

  @override
  Widget build(BuildContext context) {
    final isEmpty = products.isEmpty;

    return Scaffold(
      appBar: AppBar(
        title: Text("Search Results"),
        backgroundColor: Colors.brown,
      ),

      body: BakeryBackground( // ✅ WRAP
        child: isEmpty
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.search_off, size: 80, color: Colors.grey),
                    SizedBox(height: 10),
                    Text("No products found ❌"),
                  ],
                ),
              )
            : GridView.builder(
                padding: EdgeInsets.all(10),
                itemCount: products.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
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